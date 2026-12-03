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
  return raw
    .filter((v) => typeof v === 'string' && v.trim().length > 0)
    .map((v) => v.trim());
}

async function collectUserFamilyIds(db, uid) {
  const familyIds = new Set();

  const memberQuery = await db
    .collection('families')
    .where('memberUids', 'array-contains', uid)
    .get();
  for (const doc of memberQuery.docs) {
    familyIds.add(doc.id);
  }

  const userSnap = await db.collection('users').doc(uid).get();
  if (userSnap.exists) {
    const userData = userSnap.data() || {};
    if (typeof userData.familyId === 'string' && userData.familyId.trim()) {
      const candidateId = userData.familyId.trim();
      const famSnap = await db.collection('families').doc(candidateId).get();
      if (famSnap.exists) {
        const members = normalizeMembers((famSnap.data() || {}).memberUids);
        if (members.includes(uid)) {
          familyIds.add(candidateId);
        }
      }
    }
  }

  return Array.from(familyIds);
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

    const nowMs = nowFn();
    const nowSec = Math.floor(nowMs / 1000);
    const authTimeSec = Number(authCtx.token && authCtx.token.auth_time);
    if (!Number.isFinite(authTimeSec) || nowSec - authTimeSec > MAX_RECENT_AUTH_SECONDS) {
      throw new HttpsErrorImpl('failed-precondition', 'requires-recent-login');
    }

    const jobRef = db.collection('accountDeletionJobs').doc(uid);
    const jobState = await db.runTransaction(async (tx) => {
      const snap = await tx.get(jobRef);
      const existing = snap.exists ? snap.data() : null;
      if (existing && existing.status === 'completed') {
        return { alreadyCompleted: true };
      }
      const startedAtMs =
        existing && Number.isFinite(Number(existing.startedAtMs))
          ? Number(existing.startedAtMs)
          : nowMs;
      tx.set(jobRef, {
        uid,
        status: 'in_progress',
        startedAtMs,
        updatedAtMs: nowMs,
        lastError: null,
      });
      return { alreadyCompleted: false };
    });

    if (jobState.alreadyCompleted) {
      return { status: 'already_completed', deletedFamilyIds: [], updatedFamilyIds: [] };
    }

    const deletedFamilyIds = [];
    const updatedFamilyIds = [];

    try {
      const targetBucket = getBucket();
      const familyIds = await collectUserFamilyIds(db, uid);

      for (const familyId of familyIds) {
        const familyRef = db.collection('families').doc(familyId);
        const famSnap = await familyRef.get();
        if (!famSnap.exists) continue;

        const famData = famSnap.data() || {};
        const members = normalizeMembers(famData.memberUids);
        if (!members.includes(uid)) continue;

        const remaining = members.filter((m) => m !== uid);
        const inviteCode =
          typeof famData.inviteCode === 'string' ? famData.inviteCode.trim().toUpperCase() : '';
        const activeInviteCode =
          typeof famData.activeInviteCode === 'string'
            ? famData.activeInviteCode.trim().toUpperCase()
            : '';

        if (remaining.length === 0) {
          // Sole member: clean up family Storage files, invite docs, entitlement doc, and family tree.
          await targetBucket.deleteFiles({ prefix: `families/${familyId}/` });
          const inviteCodesToDelete = new Set([inviteCode, activeInviteCode].filter(Boolean));
          for (const code of inviteCodesToDelete) {
            await db.collection('familyInvites').doc(code).delete();
          }
          await db.collection('familyEntitlements').doc(familyId).delete();
          await db.recursiveDelete(familyRef);
          deletedFamilyIds.push(familyId);
        } else {
          // Multi-member: preserve shared data, remove uid, and safely transfer ownership if needed.
          await db.runTransaction(async (tx) => {
            const liveSnap = await tx.get(familyRef);
            if (!liveSnap.exists) return;

            const liveData = liveSnap.data() || {};
            const liveMembers = normalizeMembers(liveData.memberUids);
            if (!liveMembers.includes(uid)) return;

            const liveRemaining = liveMembers.filter((m) => m !== uid);
            if (liveRemaining.length === 0) return;

            const liveIds = normalizeMembers(liveData.memberIds).filter((m) => m !== uid);
            const isOwner = liveData.ownerId === uid || liveData.createdBy === uid;
            const nowMs = nowFn();
            const updates = {
              memberUids: liveRemaining,
              memberIds: liveIds.length > 0 ? liveIds : liveRemaining,
              updatedAtMs: nowMs,
            };

            const liveInviteCode =
              typeof liveData.inviteCode === 'string'
                ? liveData.inviteCode.trim().toUpperCase()
                : '';
            const liveActiveInviteCode =
              typeof liveData.activeInviteCode === 'string'
                ? liveData.activeInviteCode.trim().toUpperCase()
                : '';

            if (isOwner) {
              const nextOwnerUid = liveRemaining[0];
              updates.ownerId = nextOwnerUid;
              updates.createdBy = nextOwnerUid;

              const inviteRef = liveInviteCode
                ? db.collection('familyInvites').doc(liveInviteCode)
                : null;
              const activeInviteRef =
                liveActiveInviteCode && liveActiveInviteCode !== liveInviteCode
                  ? db.collection('familyInvites').doc(liveActiveInviteCode)
                  : null;

              const inviteSnap = inviteRef ? await tx.get(inviteRef) : null;
              const activeInviteSnap = activeInviteRef ? await tx.get(activeInviteRef) : null;

              if (inviteRef && inviteSnap && inviteSnap.exists) {
                const inviteData = inviteSnap.data() || {};
                if (inviteData.status === 'active' || inviteData.code) {
                  tx.set(inviteRef, {
                    ...inviteData,
                    status: 'revoked',
                    revokedAtMs: nowMs,
                    updatedAtMs: nowMs,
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
                    revokedAtMs: nowMs,
                    updatedAtMs: nowMs,
                  });
                }
              }

              if (liveActiveInviteCode) {
                updates.activeInviteCode = null;
                updates.activeInviteExpiresAtMs = null;
              }
            }

            tx.set(familyRef, { ...liveData, ...updates });
          });

          await recomputeEntitlement(db, familyId, { nowFn });
          updatedFamilyIds.push(familyId);
        }
      }

      // Clean up personal Storage files and Firestore records before deleting Auth user.
      await targetBucket.deleteFiles({ prefix: `users/${uid}/` });
      await db.collection('users').doc(uid).delete();
      await db.collection('subscriptionStates').doc(`production_${uid}`).delete();
      await db.collection('subscriptionStates').doc(`sandbox_${uid}`).delete();

      // Delete Firebase Auth user ONLY after all cleanup succeeds.
      try {
        await auth.deleteUser(uid);
      } catch (authErr) {
        if (!authErr || authErr.code !== 'auth/user-not-found') {
          throw authErr;
        }
      }

      const completedAtMs = nowFn();
      await jobRef.set({
        uid,
        status: 'completed',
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
        uid,
        status: 'failed',
        updatedAtMs: failedAtMs,
        lastError: String((err && err.message) || err),
      });

      if (err instanceof HttpsErrorImpl || (err && err.code && err.constructor === HttpsErrorImpl)) {
        throw err;
      }
      throw new HttpsErrorImpl('internal', 'Account deletion failed. Please retry.');
    }
  };
}

module.exports = {
  MAX_RECENT_AUTH_SECONDS,
  createDeleteUserAccountHandler,
};
