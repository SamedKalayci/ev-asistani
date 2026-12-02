'use strict';

const PRODUCTION_PREFIX = 'production_';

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

/**
 * Transactionally recomputes `familyEntitlements/{familyId}` from current
 * family membership and verified production `subscriptionStates`.
 * Never writes back to `families/{familyId}` or `subscriptionStates/{docId}`.
 */
async function recomputeFamilyEntitlement(db, familyId, { nowFn = () => Date.now() } = {}) {
  if (typeof familyId !== 'string' || !familyId.trim()) {
    return { status: 'invalid_family_id', changed: false };
  }

  const familyRef = db.collection('families').doc(familyId);
  const entitlementRef = db.collection('familyEntitlements').doc(familyId);
  const nowMs = nowFn();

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

function createFamilyMembershipTriggerHandler({ db, nowFn = () => Date.now() }) {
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

    return recomputeFamilyEntitlement(db, familyId, { nowFn });
  };
}

module.exports = {
  recomputeFamilyEntitlement,
  createSubscriptionStateTriggerHandler,
  createFamilyMembershipTriggerHandler,
};
