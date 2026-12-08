'use strict';

const crypto = require('node:crypto');

const ENTITLEMENT_IDS = Object.freeze(['remove_ads', 'pro', 'premium']);
const VALID_ENVIRONMENTS = new Set(['PRODUCTION', 'SANDBOX']);

/**
 * Constant-time comparison against the RevenueCat webhook Authorization header.
 */
function verifyBearerSecret(authHeader, expectedSecret) {
  if (typeof authHeader !== 'string' || typeof expectedSecret !== 'string') {
    return false;
  }
  const secret = expectedSecret.trim();
  if (!secret) return false;

  const trimmedHeader = authHeader.trim();
  const token = trimmedHeader.startsWith('Bearer ')
    ? trimmedHeader.slice('Bearer '.length).trim()
    : trimmedHeader;

  const actualBuf = Buffer.from(token, 'utf8');
  const expectedBuf = Buffer.from(secret, 'utf8');
  if (actualBuf.length !== expectedBuf.length) {
    return false;
  }
  return crypto.timingSafeEqual(actualBuf, expectedBuf);
}

/**
 * Extracts non-anonymous, deduplicated Firebase UIDs affected by a RevenueCat event.
 */
function extractAffectedUserIds(event) {
  if (!event || typeof event !== 'object') return [];

  const candidates = [];
  if (event.type === 'TRANSFER') {
    if (Array.isArray(event.transferred_from)) {
      candidates.push(...event.transferred_from);
    }
    if (Array.isArray(event.transferred_to)) {
      candidates.push(...event.transferred_to);
    }
  } else {
    if (event.app_user_id) candidates.push(event.app_user_id);
    if (event.original_app_user_id) candidates.push(event.original_app_user_id);
    if (Array.isArray(event.aliases)) {
      candidates.push(...event.aliases);
    }
  }

  const unique = new Set();
  for (const id of candidates) {
    if (typeof id !== 'string') continue;
    const trimmed = id.trim();
    if (!trimmed || trimmed.startsWith('$RCAnonymousID:')) continue;
    unique.add(trimmed);
  }
  return Array.from(unique);
}

function isPurchaseMatchingEnvironment(purchase, expectSandbox) {
  return !(purchase && typeof purchase.is_sandbox === 'boolean' && purchase.is_sandbox !== expectSandbox);
}

/**
 * Evaluates authoritative subscriber entitlements for the specified environment.
 * Prevents sandbox purchases from activating production state when subscription
 * metadata includes `is_sandbox`.
 */
function evaluateSubscriberState(subscriberPayload, environment, nowMs = Date.now()) {
  const subscriber = (subscriberPayload && subscriberPayload.subscriber) || {};
  const entitlements = subscriber.entitlements || {};
  const subscriptions = subscriber.subscriptions || {};
  const nonSubscriptions = subscriber.non_subscriptions || {};
  const expectSandbox = environment === 'SANDBOX';

  const activeEntitlements = [];
  let maxExpiresAtMs = null;
  let hasLifetime = false;
  let productIdentifier = null;
  let store = null;

  for (const entitlementId of ENTITLEMENT_IDS) {
    const ent = entitlements[entitlementId];
    if (!ent || typeof ent !== 'object') continue;

    const prodId = typeof ent.product_identifier === 'string' ? ent.product_identifier : null;
    const sub = prodId ? subscriptions[prodId] : null;
    const nonSubList = prodId && Array.isArray(nonSubscriptions[prodId]) ? nonSubscriptions[prodId] : null;

    if (sub) {
      if (!isPurchaseMatchingEnvironment(sub, expectSandbox)) {
        continue;
      }
    } else if (nonSubList && nonSubList.length > 0) {
      const matchingNonSub = nonSubList.filter((item) => isPurchaseMatchingEnvironment(item, expectSandbox));
      if (matchingNonSub.length === 0) {
        continue;
      }
    }

    const baseExpiresAtMs = ent.expires_date ? Date.parse(ent.expires_date) : null;
    const graceExpiresAtMs = ent.grace_period_expires_date ? Date.parse(ent.grace_period_expires_date) : null;

    let expiresAtMs = null;
    if (ent.expires_date) {
      const validBase = Number.isFinite(baseExpiresAtMs) ? baseExpiresAtMs : null;
      const validGrace = Number.isFinite(graceExpiresAtMs) ? graceExpiresAtMs : null;
      if (validBase !== null && validGrace !== null) {
        expiresAtMs = Math.max(validBase, validGrace);
      } else {
        expiresAtMs = validBase ?? validGrace ?? NaN;
      }
    }

    const isCurrentlyActive = expiresAtMs === null || (Number.isFinite(expiresAtMs) && expiresAtMs > nowMs);
    if (!isCurrentlyActive) continue;

    activeEntitlements.push(entitlementId);
    if (expiresAtMs === null) {
      hasLifetime = true;
    } else if (!hasLifetime && (maxExpiresAtMs === null || expiresAtMs > maxExpiresAtMs)) {
      maxExpiresAtMs = expiresAtMs;
    }

    if (!productIdentifier && prodId) {
      productIdentifier = prodId;
    }
    if (!store) {
      if (sub && typeof sub.store === 'string') {
        store = sub.store;
      } else if (nonSubList && nonSubList.length > 0) {
        const matched = nonSubList.find((item) => isPurchaseMatchingEnvironment(item, expectSandbox) && typeof item.store === 'string');
        if (matched) store = matched.store;
      }
    }
  }

  return {
    isActive: activeEntitlements.length > 0,
    activeEntitlements,
    expiresAtMs: hasLifetime ? null : maxExpiresAtMs,
    productIdentifier,
    store,
  };
}

function evaluateAllEnvironments(subscriberPayload, nowMs = Date.now()) {
  return {
    PRODUCTION: evaluateSubscriberState(subscriberPayload, 'PRODUCTION', nowMs),
    SANDBOX: evaluateSubscriberState(subscriberPayload, 'SANDBOX', nowMs),
  };
}

/**
 * Queries RevenueCat REST v1 API to verify current subscriber state.
 */
async function fetchVerifiedSubscriber(uid, apiKey, fetchImpl = fetch) {
  const url = `https://api.revenuecat.com/v1/subscribers/${encodeURIComponent(uid)}`;
  const response = await fetchImpl(url, {
    method: 'GET',
    headers: {
      Authorization: `Bearer ${apiKey}`,
      Accept: 'application/json',
    },
  });

  if (response.status === 404) {
    return { subscriber: { entitlements: {}, subscriptions: {} } };
  }
  if (!response.ok) {
    throw new Error(`RevenueCat API verification failed with status ${response.status}`);
  }
  return response.json();
}

function createRevenueCatWebhookHandler({
  db,
  getWebhookSecret,
  getApiKey,
  fetchImpl = fetch,
  nowFn = () => Date.now(),
}) {
  return async (req, res) => {
    if (req.method !== 'POST') {
      res.status(405).json({ error: 'Method Not Allowed' });
      return;
    }

    const expectedSecret = getWebhookSecret();
    const apiKey = getApiKey();
    if (!verifyBearerSecret(req.headers.authorization, expectedSecret)) {
      res.status(401).json({ error: 'Unauthorized' });
      return;
    }

    const event = req.body && req.body.event;
    if (!event || typeof event !== 'object') {
      res.status(400).json({ error: 'Missing event payload' });
      return;
    }

    const eventId = typeof event.id === 'string' ? event.id.trim() : '';
    const eventType = typeof event.type === 'string' ? event.type.trim() : 'UNKNOWN';
    const environment = typeof event.environment === 'string' ? event.environment.trim().toUpperCase() : '';
    const eventTimestampMs = Number(event.event_timestamp_ms);

    if (!eventId || !Number.isFinite(eventTimestampMs) || !VALID_ENVIRONMENTS.has(environment)) {
      res.status(400).json({ error: 'Invalid event id, timestamp, or environment' });
      return;
    }

    if (eventType === 'TEST') {
      res.status(200).json({
        status: 'ignored_test',
        updatedUids: [],
        skippedOutOfOrderUids: [],
        skippedDeletedUids: [],
      });
      return;
    }

    const affectedUserIds = extractAffectedUserIds(event);
    const nowMs = nowFn();

    // Avoid external API verification calls for UIDs already deleted/deleting.
    const precheckRefs = affectedUserIds.map((uid) => ({
      uid,
      ref: db.collection('accountDeletionJobs').doc(uid),
    }));
    const deletedPrecheckUids = new Set();
    if (precheckRefs.length > 0 && precheckRefs.every(({ ref }) => typeof ref.get === 'function')) {
      const precheckSnaps = await Promise.all(precheckRefs.map(({ ref }) => ref.get()));
      for (let i = 0; i < precheckRefs.length; i++) {
        const snap = precheckSnaps[i];
        const jobData = snap && snap.exists ? snap.data() || {} : null;
        if (jobData && (jobData.status === 'in_progress' || jobData.status === 'completed')) {
          deletedPrecheckUids.add(precheckRefs[i].uid);
        }
      }
    }
    const nonDeletedPrecheckUids = affectedUserIds.filter((uid) => !deletedPrecheckUids.has(uid));

    // Verify authoritative entitlements via RevenueCat API before entering transaction.
    let verifiedByUid;
    try {
      const entries = await Promise.all(
        nonDeletedPrecheckUids.map(async (uid) => {
          const payload = await fetchVerifiedSubscriber(uid, apiKey, fetchImpl);
          const evaluated = evaluateSubscriberState(payload, environment, nowMs);
          return [uid, evaluated];
        })
      );
      verifiedByUid = new Map(entries);
    } catch (err) {
      res.status(502).json({ error: 'Failed to verify entitlements with RevenueCat API' });
      return;
    }

    const envPrefix = environment.toLowerCase();
    const eventRef = db.collection('revenueCatWebhookEvents').doc(eventId);

    const outcome = await db.runTransaction(async (tx) => {
      const existingEvent = await tx.get(eventRef);
      if (existingEvent.exists) {
        return {
          status: 'duplicate',
          updatedUids: [],
          skippedOutOfOrderUids: [],
          skippedDeletedUids: [],
        };
      }

      const stateRefs = affectedUserIds.map((uid) => ({
        uid,
        stateRef: db.collection('subscriptionStates').doc(`${envPrefix}_${uid}`),
        jobRef: db.collection('accountDeletionJobs').doc(uid),
      }));

      const [stateSnaps, jobSnaps] = await Promise.all([
        Promise.all(stateRefs.map(({ stateRef }) => tx.get(stateRef))),
        Promise.all(stateRefs.map(({ jobRef }) => tx.get(jobRef))),
      ]);

      const updatedUids = [];
      const skippedOutOfOrderUids = [];
      const skippedDeletedUids = [];

      for (let i = 0; i < stateRefs.length; i++) {
        const { uid, stateRef } = stateRefs[i];
        const snap = stateSnaps[i];
        const jobSnap = jobSnaps[i];
        const jobData = jobSnap && jobSnap.exists ? jobSnap.data() || {} : null;

        if (jobData && (jobData.status === 'in_progress' || jobData.status === 'completed')) {
          skippedDeletedUids.push(uid);
          continue;
        }

        const existingData = snap.exists ? snap.data() : null;
        const lastTs = existingData && Number(existingData.lastEventTimestampMs);

        if (Number.isFinite(lastTs) && lastTs > eventTimestampMs) {
          skippedOutOfOrderUids.push(uid);
          continue;
        }

        const verified = verifiedByUid.get(uid);
        if (!verified) {
          skippedDeletedUids.push(uid);
          continue;
        }

        tx.set(stateRef, {
          uid,
          environment,
          isActive: verified.isActive,
          activeEntitlements: verified.activeEntitlements,
          expiresAtMs: verified.expiresAtMs,
          productIdentifier: verified.productIdentifier,
          store: verified.store,
          lastEventId: eventId,
          lastEventTimestampMs: eventTimestampMs,
          lastEventType: eventType,
          verifiedAtMs: nowMs,
        });
        updatedUids.push(uid);
      }

      tx.set(eventRef, {
        eventId,
        eventType,
        environment,
        eventTimestampMs,
        affectedUserIds: updatedUids,
        skippedDeletedUids,
        processedAtMs: nowMs,
      });

      return {
        status: 'processed',
        updatedUids,
        skippedOutOfOrderUids,
        skippedDeletedUids,
      };
    });

    res.status(200).json(outcome);
  };
}

module.exports = {
  ENTITLEMENT_IDS,
  verifyBearerSecret,
  extractAffectedUserIds,
  evaluateSubscriberState,
  evaluateAllEnvironments,
  fetchVerifiedSubscriber,
  createRevenueCatWebhookHandler,
};
