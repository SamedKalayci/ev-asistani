'use strict';

const {
  fetchVerifiedSubscriber,
  evaluateAllEnvironments,
} = require('./revenuecat_webhook');

const PRODUCTION_PREFIX = 'production_';
const SANDBOX_PREFIX = 'sandbox_';
const DEFAULT_SYNC_COOLDOWN_MS = 30 * 1000;

class FallbackHttpsError extends Error {
  constructor(code, message) {
    super(message);
    this.code = code;
  }
}

function getHttpsErrorClass() {
  try {
    const { HttpsError } = require('firebase-functions/v2/https');
    if (typeof HttpsError === 'function') return HttpsError;
  } catch (_) {}
  return FallbackHttpsError;
}

function normalizeMemberUids(rawMembers) {
  if (!Array.isArray(rawMembers)) return [];
  const set = new Set();
  for (const item of rawMembers) {
    if (typeof item !== 'string') continue;
    const trimmed = item.trim();
    if (trimmed) set.add(trimmed);
  }
  return Array.from(set).sort();
}

function arraysEqual(a, b) {
  if (a.length !== b.length) return false;
  for (let i = 0; i < a.length; i++) {
    if (a[i] !== b[i]) return false;
  }
  return true;
}

function isVerifiedProductionActive(subData, nowMs) {
  if (!subData || typeof subData !== 'object') return false;
  if (subData.environment !== 'PRODUCTION' || subData.isActive !== true) {
    return false;
  }
  if (subData.expiresAtMs === null || subData.expiresAtMs === undefined) {
    return true;
  }
  const expiresAtMs = Number(subData.expiresAtMs);
  return Number.isFinite(expiresAtMs) && expiresAtMs > nowMs;
}

function isWithinCooldown(subData, nowMs, cooldownMs) {
  if (!subData || typeof subData !== 'object' || cooldownMs <= 0) return false;
  const verifiedAtMs = Number(subData.verifiedAtMs);
  return Number.isFinite(verifiedAtMs) && nowMs - verifiedAtMs < cooldownMs;
}

function hasSameSemanticSubscription(existing, nextEval, env) {
  if (!existing || typeof existing !== 'object') return false;
  return (
    existing.environment === env &&
    existing.isActive === nextEval.isActive &&
    existing.expiresAtMs === nextEval.expiresAtMs &&
    existing.productIdentifier === nextEval.productIdentifier &&
    existing.store === nextEval.store &&
    arraysEqual(
      normalizeMemberUids(existing.activeEntitlements),
      normalizeMemberUids(nextEval.activeEntitlements)
    )
  );
}

async function upsertVerifiedStatesForUid(
  db,
  uid,
  { apiKey, fetchImpl = fetch, nowFn = () => Date.now() }
) {
  const nowMs = nowFn();
  const payload = await fetchVerifiedSubscriber(uid, apiKey, fetchImpl);
  const evaluated = evaluateAllEnvironments(payload, nowMs);

  const prodRef = db.collection('subscriptionStates').doc(`${PRODUCTION_PREFIX}${uid}`);
  const sandboxRef = db.collection('subscriptionStates').doc(`${SANDBOX_PREFIX}${uid}`);

  await db.runTransaction(async (tx) => {
    const [prodSnap, sandboxSnap] = await Promise.all([
      tx.get(prodRef),
      tx.get(sandboxRef),
    ]);

    const writeEnvState = (ref, snap, env, envEval) => {
      const existing = snap && snap.exists ? snap.data() || {} : null;
      tx.set(ref, {
        uid,
        environment: env,
        isActive: envEval.isActive,
        activeEntitlements: envEval.activeEntitlements,
        expiresAtMs: envEval.expiresAtMs,
        productIdentifier: envEval.productIdentifier,
        store: envEval.store,
        lastEventId: existing && existing.lastEventId !== undefined ? existing.lastEventId : null,
        lastEventTimestampMs:
          existing && existing.lastEventTimestampMs !== undefined
            ? existing.lastEventTimestampMs
            : null,
        lastEventType:
          existing && existing.lastEventType !== undefined ? existing.lastEventType : null,
        verifiedAtMs: nowMs,
      });
    };

    writeEnvState(prodRef, prodSnap, 'PRODUCTION', evaluated.PRODUCTION);

    const sandboxExisting = sandboxSnap && sandboxSnap.exists ? sandboxSnap.data() : null;
    if (
      (evaluated.SANDBOX.isActive || sandboxExisting !== null) &&
      !hasSameSemanticSubscription(sandboxExisting, evaluated.SANDBOX, 'SANDBOX')
    ) {
      writeEnvState(sandboxRef, sandboxSnap, 'SANDBOX', evaluated.SANDBOX);
    }
  });

  return evaluated;
}

function needsRevenueCatRefresh(subData, nowMs, cooldownMs) {
  if (isWithinCooldown(subData, nowMs, cooldownMs)) return false;
  if (!subData || typeof subData !== 'object') return true;
  if (
    subData.isActive === true &&
    subData.expiresAtMs !== null &&
    subData.expiresAtMs !== undefined
  ) {
    const expiresAtMs = Number(subData.expiresAtMs);
    if (Number.isFinite(expiresAtMs) && expiresAtMs <= nowMs) {
      return true;
    }
  }
  return false;
}

async function backfillMissingMemberStates(
  db,
  familyId,
  {
    nowMs,
    apiKey,
    fetchImpl = fetch,
    nowFn = () => Date.now(),
    cooldownMs = DEFAULT_SYNC_COOLDOWN_MS,
  }
) {
  if (typeof apiKey !== 'string' || !apiKey.trim()) return;

  try {
    const familyRef = db.collection('families').doc(familyId);
    const uidsToSync = await db.runTransaction(async (tx) => {
      const familySnap = await tx.get(familyRef);
      if (!familySnap.exists) return [];

      const familyData = familySnap.data() || {};
      const memberUids = normalizeMemberUids(familyData.memberUids);
      if (memberUids.length === 0) return [];

      const prodRefs = memberUids.map((uid) =>
        db.collection('subscriptionStates').doc(`${PRODUCTION_PREFIX}${uid}`)
      );
      const prodSnaps = await Promise.all(prodRefs.map((ref) => tx.get(ref)));

      const pending = [];
      for (let i = 0; i < memberUids.length; i++) {
        const prodData = prodSnaps[i] && prodSnaps[i].exists ? prodSnaps[i].data() : null;
        if (needsRevenueCatRefresh(prodData, nowMs, cooldownMs)) {
          pending.push(memberUids[i]);
        }
      }
      return pending;
    });

    for (const uid of uidsToSync) {
      try {
        await upsertVerifiedStatesForUid(db, uid, { apiKey, fetchImpl, nowFn });
      } catch (_) {
        // Transient RevenueCat API failure falls back to existing Firestore subscriptionStates.
      }
    }
  } catch (_) {
    // Graceful fallback to Firestore state when backfill pre-check fails.
  }
}

/**
 * Transactionally recomputes `familyEntitlements/{familyId}` from current
 * family membership and verified production `subscriptionStates`.
 * Never writes back to `families/{familyId}` or `subscriptionStates/{docId}`.
 */
async function recomputeFamilyEntitlement(
  db,
  familyId,
  {
    nowFn = () => Date.now(),
    apiKey = null,
    fetchImpl = fetch,
    cooldownMs = DEFAULT_SYNC_COOLDOWN_MS,
  } = {}
) {
  if (typeof familyId !== 'string' || !familyId.trim()) {
    return { status: 'invalid_family_id', changed: false };
  }

  const nowMs = nowFn();

  if (typeof apiKey === 'string' && apiKey.trim()) {
    await backfillMissingMemberStates(db, familyId, {
      nowMs,
      apiKey,
      fetchImpl,
      nowFn,
      cooldownMs,
    });
  }

  const familyRef = db.collection('families').doc(familyId);
  const entitlementRef = db.collection('familyEntitlements').doc(familyId);

  return db.runTransaction(async (tx) => {
    const [familySnap, existingEntSnap] = await Promise.all([
      tx.get(familyRef),
      tx.get(entitlementRef),
    ]);

    if (!familySnap.exists) {
      if (existingEntSnap.exists) {
        tx.delete(entitlementRef);
        return { status: 'deleted', changed: true };
      }
      return { status: 'unchanged', changed: false };
    }

    const familyData = familySnap.data() || {};
    const memberUids = normalizeMemberUids(familyData.memberUids);
    const subRefs = memberUids.map((uid) =>
      db.collection('subscriptionStates').doc(`${PRODUCTION_PREFIX}${uid}`)
    );
    const subSnaps = subRefs.length > 0 ? await Promise.all(subRefs.map((ref) => tx.get(ref))) : [];

    const activeSubscriberUids = [];
    let hasLifetime = false;
    let maxExpiresAtMs = null;

    for (let i = 0; i < memberUids.length; i++) {
      const uid = memberUids[i];
      const subSnap = subSnaps[i];
      const subData = subSnap && subSnap.exists ? subSnap.data() : null;
      if (!isVerifiedProductionActive(subData, nowMs)) continue;

      activeSubscriberUids.push(uid);
      if (subData.expiresAtMs === null || subData.expiresAtMs === undefined) {
        hasLifetime = true;
      } else if (!hasLifetime) {
        const exp = Number(subData.expiresAtMs);
        if (maxExpiresAtMs === null || exp > maxExpiresAtMs) {
          maxExpiresAtMs = exp;
        }
      }
    }

    const verifiedAdFree = activeSubscriberUids.length > 0;
    const legacyCompatibilityAdFree = familyData.legacyAdFree === true;
    const isAdFree = verifiedAdFree;
    const computedExpiresAtMs = hasLifetime ? null : maxExpiresAtMs;
    const memberCount = memberUids.length;

    const existing = existingEntSnap.exists ? existingEntSnap.data() : null;
    if (
      existing &&
      existing.isAdFree === isAdFree &&
      existing.verifiedAdFree === verifiedAdFree &&
      existing.legacyCompatibilityAdFree === legacyCompatibilityAdFree &&
      existing.maxExpiresAtMs === computedExpiresAtMs &&
      existing.memberCount === memberCount &&
      arraysEqual(normalizeMemberUids(existing.activeSubscriberUids), activeSubscriberUids)
    ) {
      return {
        status: 'unchanged',
        changed: false,
        isAdFree,
        activeSubscriberUids,
      };
    }

    tx.set(entitlementRef, {
      familyId,
      isAdFree,
      verifiedAdFree,
      legacyCompatibilityAdFree,
      activeSubscriberUids,
      maxExpiresAtMs: computedExpiresAtMs,
      memberCount,
      updatedAtMs: nowMs,
    });

    return {
      status: 'updated',
      changed: true,
      isAdFree,
      activeSubscriberUids,
    };
  });
}

async function syncUserSubscriptionFromRevenueCat(
  db,
  uid,
  {
    apiKey,
    fetchImpl = fetch,
    nowFn = () => Date.now(),
    cooldownMs = DEFAULT_SYNC_COOLDOWN_MS,
  }
) {
  const nowMs = nowFn();
  const prodRef = db.collection('subscriptionStates').doc(`${PRODUCTION_PREFIX}${uid}`);
  const existingProdData = await db.runTransaction(async (tx) => {
    const snap = await tx.get(prodRef);
    return snap && snap.exists ? snap.data() : null;
  });

  if (isWithinCooldown(existingProdData, nowMs, cooldownMs)) {
    return {
      status: 'rate_limited',
      uid,
      isProductionActive: isVerifiedProductionActive(existingProdData, nowMs),
      isSandboxActive: false,
      updatedFamilies: [],
    };
  }

  const evaluated = await upsertVerifiedStatesForUid(db, uid, {
    apiKey,
    fetchImpl,
    nowFn: () => nowMs,
  });

  const familiesSnap = await db
    .collection('families')
    .where('memberUids', 'array-contains', uid)
    .get();

  const updatedFamilies = [];
  for (const familyDoc of familiesSnap.docs) {
    const outcome = await recomputeFamilyEntitlement(db, familyDoc.id, {
      nowFn: () => nowMs,
    });
    updatedFamilies.push({ familyId: familyDoc.id, ...outcome });
  }

  return {
    status: 'synced',
    uid,
    isProductionActive: evaluated.PRODUCTION.isActive,
    isSandboxActive: evaluated.SANDBOX.isActive,
    updatedFamilies,
  };
}

function createSubscriptionStateTriggerHandler({ db, nowFn = () => Date.now() }) {
  return async (event) => {
    const docId = event && event.params && event.params.docId;
    if (typeof docId !== 'string' || !docId.startsWith(PRODUCTION_PREFIX)) {
      return { status: 'ignored_sandbox', updatedFamilies: [] };
    }

    const uid = docId.slice(PRODUCTION_PREFIX.length);
    if (!uid) {
      return { status: 'ignored_invalid', updatedFamilies: [] };
    }

    const beforeSnap = event && event.data && event.data.before;
    const afterSnap = event && event.data && event.data.after;
    if (beforeSnap && afterSnap && beforeSnap.exists && afterSnap.exists) {
      const beforeData = beforeSnap.data() || {};
      const afterData = afterSnap.data() || {};
      if (
        beforeData.environment === afterData.environment &&
        beforeData.isActive === afterData.isActive &&
        beforeData.expiresAtMs === afterData.expiresAtMs
      ) {
        return { status: 'skipped_unchanged', updatedFamilies: [] };
      }
    }

    const familiesSnap = await db
      .collection('families')
      .where('memberUids', 'array-contains', uid)
      .get();

    const results = [];
    for (const familyDoc of familiesSnap.docs) {
      const outcome = await recomputeFamilyEntitlement(db, familyDoc.id, { nowFn });
      results.push({ familyId: familyDoc.id, ...outcome });
    }
    return { status: 'processed', updatedFamilies: results };
  };
}

function createFamilyMembershipTriggerHandler({
  db,
  nowFn = () => Date.now(),
  getApiKey = null,
  fetchImpl = fetch,
  cooldownMs = DEFAULT_SYNC_COOLDOWN_MS,
}) {
  return async (event) => {
    const familyId = event && event.params && event.params.familyId;
    const beforeSnap = event && event.data && event.data.before;
    const afterSnap = event && event.data && event.data.after;

    if (beforeSnap && afterSnap && beforeSnap.exists && afterSnap.exists) {
      const beforeData = beforeSnap.data() || {};
      const afterData = afterSnap.data() || {};
      const sameMembers = arraysEqual(
        normalizeMemberUids(beforeData.memberUids),
        normalizeMemberUids(afterData.memberUids)
      );
      const sameLegacy = (beforeData.legacyAdFree === true) === (afterData.legacyAdFree === true);
      if (sameMembers && sameLegacy) {
        return { status: 'skipped_irrelevant', changed: false };
      }
    }

    let apiKey = null;
    if (typeof getApiKey === 'function') {
      try {
        apiKey = getApiKey();
      } catch (_) {
        apiKey = null;
      }
    }

    return recomputeFamilyEntitlement(db, familyId, {
      nowFn,
      apiKey,
      fetchImpl,
      cooldownMs,
    });
  };
}

function createSyncSubscriptionEntitlementHandler({
  db,
  getApiKey,
  fetchImpl = fetch,
  nowFn = () => Date.now(),
  cooldownMs = DEFAULT_SYNC_COOLDOWN_MS,
  HttpsErrorImpl = getHttpsErrorClass(),
}) {
  return async (request) => {
    const authCtx = request && request.auth;
    const uid = authCtx && typeof authCtx.uid === 'string' ? authCtx.uid.trim() : '';
    if (!uid) {
      throw new HttpsErrorImpl('unauthenticated', 'Authentication required.');
    }

    const apiKey = typeof getApiKey === 'function' ? getApiKey() : null;
    if (typeof apiKey !== 'string' || !apiKey.trim()) {
      throw new HttpsErrorImpl('failed-precondition', 'RevenueCat API key is not configured.');
    }

    try {
      return await syncUserSubscriptionFromRevenueCat(db, uid, {
        apiKey,
        fetchImpl,
        nowFn,
        cooldownMs,
      });
    } catch (err) {
      if (err instanceof HttpsErrorImpl || (err && err.code && err.constructor === HttpsErrorImpl)) {
        throw err;
      }
      throw new HttpsErrorImpl('unavailable', 'Failed to verify entitlements with RevenueCat.');
    }
  };
}

module.exports = {
  DEFAULT_SYNC_COOLDOWN_MS,
  recomputeFamilyEntitlement,
  syncUserSubscriptionFromRevenueCat,
  createSubscriptionStateTriggerHandler,
  createFamilyMembershipTriggerHandler,
  createSyncSubscriptionEntitlementHandler,
};
