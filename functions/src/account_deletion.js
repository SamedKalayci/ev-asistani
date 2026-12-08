'use strict';

const { recomputeFamilyEntitlement } = require('./family_entitlement_sync');

const MAX_RECENT_AUTH_SECONDS = 300;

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

function normalizeMembers(raw) {
  if (!Array.isArray(raw)) return [];
  return Array.from(
    new Set(
      raw
        .filter((v) => typeof v === 'string' && v.trim().length > 0)
        .map((v) => v.trim())
    )
  );
}

async function collectUserFamilyIds(db, uid) {
  const familyIds = new Set();

  const [memberUidsQuery, memberIdsQuery, ownerQuery, createdByQuery] = await Promise.all([
    db.collection('families').where('memberUids', 'array-contains', uid).get(),
    db.collection('families').where('memberIds', 'array-contains', uid).get(),
    db.collection('families').where('ownerId', '==', uid).get(),
    db.collection('families').where('createdBy', '==', uid).get(),
  ]);

  for (const snap of [memberUidsQuery, memberIdsQuery, ownerQuery, createdByQuery]) {
    if (!snap || !Array.isArray(snap.docs)) continue;
    for (const doc of snap.docs) {
      familyIds.add(doc.id);
    }
  }

  const userSnap = await db.collection('users').doc(uid).get();
  if (userSnap.exists) {
    const userData = userSnap.data() || {};
    if (typeof userData.familyId === 'string' && userData.familyId.trim()) {
      const candidateId = userData.familyId.trim();
      const famSnap = await db.collection('families').doc(candidateId).get();
      if (famSnap.exists) {
        const famData = famSnap.data() || {};
        const members = normalizeMembers(famData.memberUids);
        const ids = normalizeMembers(famData.memberIds);
        if (
          members.includes(uid) ||
          ids.includes(uid) ||
          famData.ownerId === uid ||
          famData.createdBy === uid ||
          (members.length === 0 && ids.length === 0)
        ) {
          familyIds.add(candidateId);
        }
      }
    }
  }

  return Array.from(familyIds);
}

async function deleteFamilyInvitesForFamily(db, familyId, knownInviteCodes = []) {
  const codes = new Set();
  for (const raw of knownInviteCodes) {
    if (typeof raw === 'string' && raw.trim()) {
      codes.add(raw.trim().toUpperCase());
    }
  }

  try {
    const byFamilySnap = await db
      .collection('familyInvites')
      .where('familyId', '==', familyId)
      .get();
    if (byFamilySnap && Array.isArray(byFamilySnap.docs)) {
      for (const doc of byFamilySnap.docs) {
        codes.add(doc.id);
      }
    }
  } catch (_) {}

  for (const code of codes) {
    await db.collection('familyInvites').doc(code).delete();
  }
}

async function executeAccountDeletion({
  db,
  auth,
  bucket,
  getBucket = () => bucket,
  uid,
  nowFn = () => Date.now(),
  recomputeEntitlement = recomputeFamilyEntitlement,
}) {
  const cleanUid = typeof uid === 'string' ? uid.trim() : '';
  if (!cleanUid) {
    throw new Error('Target uid is required for account deletion.');
  }

  const nowMs = nowFn();
  const jobRef = db.collection('accountDeletionJobs').doc(cleanUid);
  const jobState = await db.runTransaction(async (tx) => {
    const snap = await tx.get(jobRef);
    const existing = snap.exists ? snap.data() : null;
    if (existing && existing.status === 'completed') {
      return { alreadyCompleted: true, startedAtMs: existing.startedAtMs ?? nowMs };
    }
    const startedAtMs =
      existing && Number.isFinite(Number(existing.startedAtMs))
        ? Number(existing.startedAtMs)
        : nowMs;
    tx.set(jobRef, {
      uid: cleanUid,
      status: 'in_progress',
      startedAtMs,
      updatedAtMs: nowMs,
      lastError: null,
    });
    return { alreadyCompleted: false, startedAtMs };
  });

  if (jobState.alreadyCompleted) {
    return { status: 'already_completed', deletedFamilyIds: [], updatedFamilyIds: [] };
  }

  const deletedFamilyIds = [];
  const updatedFamilyIds = [];

  try {
    const targetBucket = getBucket();
    const familyIds = await collectUserFamilyIds(db, cleanUid);

    for (const familyId of familyIds) {
      const familyRef = db.collection('families').doc(familyId);

      // Transactionally lock deletion (for last member / empty family) OR remove member & transfer ownership.
      const txOutcome = await db.runTransaction(async (tx) => {
        const liveSnap = await tx.get(familyRef);
        if (!liveSnap.exists) return { action: 'skip' };

        const liveData = liveSnap.data() || {};
        const rawMembers = normalizeMembers(liveData.memberUids);
        const rawIds = normalizeMembers(liveData.memberIds);
        const combinedMembers = rawMembers.length > 0 ? rawMembers : rawIds;
        const isAssociated =
          combinedMembers.includes(cleanUid) ||
          liveData.ownerId === cleanUid ||
          liveData.createdBy === cleanUid ||
          combinedMembers.length === 0;
        if (!isAssociated) return { action: 'skip' };

        const liveRemaining = combinedMembers.filter((m) => m !== cleanUid);
        const liveRemainingIds = rawIds.filter((m) => m !== cleanUid);
        const txNowMs = nowFn();

        const liveInviteCode =
          typeof liveData.inviteCode === 'string'
            ? liveData.inviteCode.trim().toUpperCase()
            : '';
        const liveActiveInviteCode =
          typeof liveData.activeInviteCode === 'string'
            ? liveData.activeInviteCode.trim().toUpperCase()
            : '';

        const inviteRef = liveInviteCode
          ? db.collection('familyInvites').doc(liveInviteCode)
          : null;
        const activeInviteRef =
          liveActiveInviteCode && liveActiveInviteCode !== liveInviteCode
            ? db.collection('familyInvites').doc(liveActiveInviteCode)
            : null;

        const isOwner = liveData.ownerId === cleanUid || liveData.createdBy === cleanUid;
        const nextOwnerUid = liveRemaining.length > 0 ? liveRemaining[0] : null;
        const nextOwnerRef =
          liveRemaining.length > 0 && isOwner && nextOwnerUid
            ? db.collection('users').doc(nextOwnerUid)
            : null;

        const [inviteSnap, activeInviteSnap, nextOwnerSnap] = await Promise.all([
          inviteRef ? tx.get(inviteRef) : Promise.resolve(null),
          activeInviteRef ? tx.get(activeInviteRef) : Promise.resolve(null),
          nextOwnerRef ? tx.get(nextOwnerRef) : Promise.resolve(null),
        ]);

        if (liveRemaining.length === 0) {
          // Atomically mark family as deletionInProgress to block concurrent invite redemptions/generations.
          if (inviteRef && inviteSnap && inviteSnap.exists) {
            const inviteData = inviteSnap.data() || {};
            if (inviteData.status !== 'used' && inviteData.status !== 'revoked') {
              tx.set(inviteRef, {
                ...inviteData,
                status: 'revoked',
                revokedAtMs: txNowMs,
                updatedAtMs: txNowMs,
              });
            }
          }
          if (activeInviteRef && activeInviteSnap && activeInviteSnap.exists) {
            const activeData = activeInviteSnap.data() || {};
            if (activeData.status !== 'used' && activeData.status !== 'revoked') {
              tx.set(activeInviteRef, {
                ...activeData,
                status: 'revoked',
                revokedAtMs: txNowMs,
                updatedAtMs: txNowMs,
              });
            }
          }
          tx.set(familyRef, {
            ...liveData,
            memberUids: [],
            memberIds: [],
            activeInviteCode: null,
            activeInviteExpiresAtMs: null,
            deletionInProgress: true,
            deletingByUid: cleanUid,
            updatedAtMs: txNowMs,
          });
          return {
            action: 'delete_family',
            inviteCodes: [liveInviteCode, liveActiveInviteCode].filter(Boolean),
          };
        }

        // Multi-member family: preserve all shared data, remove departing user, and transfer ownership cleanly.
        const updates = {
          memberUids: liveRemaining,
          memberIds: liveRemainingIds.length > 0 ? liveRemainingIds : liveRemaining,
          updatedAtMs: txNowMs,
        };

        if (isOwner && nextOwnerUid) {
          updates.ownerId = nextOwnerUid;
          updates.createdBy = nextOwnerUid;

          if (nextOwnerRef && nextOwnerSnap && nextOwnerSnap.exists) {
            tx.set(nextOwnerRef, {
              ...(nextOwnerSnap.data() || {}),
              role: 'owner',
              updatedAtMs: txNowMs,
            });
          }

          if (inviteRef && inviteSnap && inviteSnap.exists) {
            const inviteData = inviteSnap.data() || {};
            if (inviteData.status === 'active' || inviteData.code) {
              tx.set(inviteRef, {
                ...inviteData,
                status: 'revoked',
                revokedAtMs: txNowMs,
                updatedAtMs: txNowMs,
              });
            } else {
              tx.set(inviteRef, { ...inviteData, ownerId: nextOwnerUid });
            }
          }

          if (activeInviteRef && activeInviteSnap && activeInviteSnap.exists) {
            const activeInviteData = activeInviteSnap.data() || {};
            if (activeInviteData.status !== 'used' && activeInviteData.status !== 'revoked') {
              tx.set(activeInviteRef, {
                ...activeInviteData,
                status: 'revoked',
                revokedAtMs: txNowMs,
                updatedAtMs: txNowMs,
              });
            }
          }

          if (liveActiveInviteCode) {
            updates.activeInviteCode = null;
            updates.activeInviteExpiresAtMs = null;
          }
        }

        tx.set(familyRef, { ...liveData, ...updates });
        return { action: 'updated_family' };
      });

      if (txOutcome.action === 'delete_family') {
        await targetBucket.deleteFiles({ prefix: `families/${familyId}/` });
        await deleteFamilyInvitesForFamily(db, familyId, txOutcome.inviteCodes);
        await db.collection('familyEntitlements').doc(familyId).delete();
        await db.recursiveDelete(familyRef);
        deletedFamilyIds.push(familyId);
      } else if (txOutcome.action === 'updated_family') {
        await recomputeEntitlement(db, familyId, { nowFn });
        updatedFamilyIds.push(familyId);
      }
    }

    // Clean up personal Storage files and Firestore records (including user subcollections & rate limits) before deleting Auth user.
    await targetBucket.deleteFiles({ prefix: `users/${cleanUid}/` });
    await db.recursiveDelete(db.collection('users').doc(cleanUid));
    await db.collection('subscriptionStates').doc(`production_${cleanUid}`).delete();
    await db.collection('subscriptionStates').doc(`sandbox_${cleanUid}`).delete();
    await db.collection('inviteRateLimits').doc(`generate_${cleanUid}`).delete();
    await db.collection('inviteRateLimits').doc(`redeem_${cleanUid}`).delete();

    // Delete Firebase Auth user ONLY after all cleanup succeeds.
    try {
      await auth.deleteUser(cleanUid);
    } catch (authErr) {
      if (!authErr || authErr.code !== 'auth/user-not-found') {
        throw authErr;
      }
    }

    const completedAtMs = nowFn();
    await jobRef.set({
      uid: cleanUid,
      status: 'completed',
      startedAtMs: jobState.startedAtMs,
      completedAtMs,
      updatedAtMs: completedAtMs,
      deletedFamilyIds,
      updatedFamilyIds,
      lastError: null,
    });

    return { status: 'completed', deletedFamilyIds, updatedFamilyIds };
  } catch (err) {
    const failedAtMs = nowFn();
    await jobRef.set({
      uid: cleanUid,
      status: 'failed',
      startedAtMs: jobState.startedAtMs,
      updatedAtMs: failedAtMs,
      lastError: String((err && err.message) || err),
    });
    throw err;
  }
}

function createDeleteUserAccountHandler({
  db,
  auth,
  bucket,
  getBucket = () => bucket,
  nowFn = () => Date.now(),
  recomputeEntitlement = recomputeFamilyEntitlement,
  HttpsErrorImpl = getHttpsErrorClass(),
}) {
  return async (request) => {
    const authCtx = request && request.auth;
    const uid = authCtx && typeof authCtx.uid === 'string' ? authCtx.uid.trim() : '';
    if (!uid) {
      throw new HttpsErrorImpl('unauthenticated', 'Authentication required.');
    }

    const signInProvider =
      authCtx.token &&
      authCtx.token.firebase &&
      typeof authCtx.token.firebase.sign_in_provider === 'string'
        ? authCtx.token.firebase.sign_in_provider
        : '';
    const isAnonymousSession = signInProvider === 'anonymous';

    if (!isAnonymousSession) {
      const nowMs = nowFn();
      const nowSec = Math.floor(nowMs / 1000);
      const authTimeSec = Number(authCtx.token && authCtx.token.auth_time);
      if (!Number.isFinite(authTimeSec) || nowSec - authTimeSec > MAX_RECENT_AUTH_SECONDS) {
        throw new HttpsErrorImpl('failed-precondition', 'requires-recent-login');
      }
    }

    try {
      return await executeAccountDeletion({
        db,
        auth,
        bucket,
        getBucket,
        uid,
        nowFn,
        recomputeEntitlement,
      });
    } catch (err) {
      if (err instanceof HttpsErrorImpl || (err && err.code && err.constructor === HttpsErrorImpl)) {
        throw err;
      }
      throw new HttpsErrorImpl('internal', 'Account deletion failed. Please retry.');
    }
  };
}

module.exports = {
  MAX_RECENT_AUTH_SECONDS,
  collectUserFamilyIds,
  executeAccountDeletion,
  createDeleteUserAccountHandler,
};
