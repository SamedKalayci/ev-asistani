'use strict';

const crypto = require('node:crypto');
const { recomputeFamilyEntitlement } = require('./family_entitlement_sync');

function normalizeMemberUids(rawMembers) {
  if (!Array.isArray(rawMembers)) return [];
  const set = new Set();
  for (const item of rawMembers) {
    if (typeof item !== 'string') continue;
    const trimmed = item.trim();
    if (trimmed) set.add(trimmed);
  }
  return Array.from(set);
}

const INVITE_CODE_LENGTH = 10;
const INVITE_TTL_MS = 15 * 60 * 1000;
const INVITE_ALPHABET = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

const DEFAULT_GENERATE_RATE_LIMIT = {
  maxAttempts: 5,
  windowMs: 10 * 60 * 1000,
};

const DEFAULT_REDEEM_RATE_LIMIT = {
  maxAttempts: 10,
  windowMs: 15 * 60 * 1000,
};

class FallbackHttpsError extends Error {
  constructor(code, message, details = null) {
    super(message);
    this.code = code;
    this.details = details;
  }
}

function getHttpsErrorClass() {
  try {
    const { HttpsError } = require('firebase-functions/v2/https');
    if (typeof HttpsError === 'function') return HttpsError;
  } catch (_) {}
  return FallbackHttpsError;
}

function generateSecureInviteCode(randomIntFn = crypto.randomInt) {
  let code = '';
  for (let i = 0; i < INVITE_CODE_LENGTH; i++) {
    code += INVITE_ALPHABET[randomIntFn(0, INVITE_ALPHABET.length)];
  }
  return code;
}

function normalizeInviteCode(raw) {
  if (typeof raw !== 'string') return '';
  return raw.trim().toUpperCase();
}

function isValidInviteCodeFormat(code) {
  return /^[A-Z0-9]{10}$/.test(code);
}

async function consumeRateLimit(
  db,
  docId,
  { nowMs, maxAttempts, windowMs, HttpsErrorImpl }
) {
  if (!Number.isFinite(maxAttempts) || maxAttempts <= 0) return;

  const limitRef = db.collection('inviteRateLimits').doc(docId);
  const cutoffMs = nowMs - windowMs;

  await db.runTransaction(async (tx) => {
    const snap = await tx.get(limitRef);
    const existing = snap.exists ? snap.data() || {} : {};
    const rawTimestamps = Array.isArray(existing.timestamps) ? existing.timestamps : [];
    const recent = rawTimestamps
      .map((ts) => Number(ts))
      .filter((ts) => Number.isFinite(ts) && ts > cutoffMs);

    if (recent.length >= maxAttempts) {
      const oldestMs = recent[0];
      const retryAfterMs = Math.max(1000, oldestMs + windowMs - nowMs);
      throw new HttpsErrorImpl(
        'resource-exhausted',
        'Too many attempts. Please wait a moment and try again.',
        { reason: 'rate-limited', retryAfterMs }
      );
    }

    recent.push(nowMs);
    tx.set(limitRef, {
      timestamps: recent,
      updatedAtMs: nowMs,
    });
  });
}

function createGenerateFamilyInviteHandler({
  db,
  nowFn = () => Date.now(),
  generateCode = generateSecureInviteCode,
  rateLimitConfig = DEFAULT_GENERATE_RATE_LIMIT,
  HttpsErrorImpl = getHttpsErrorClass(),
}) {
  return async (request) => {
    const authCtx = request && request.auth;
    const uid = authCtx && typeof authCtx.uid === 'string' ? authCtx.uid.trim() : '';
    if (!uid) {
      throw new HttpsErrorImpl('unauthenticated', 'Authentication required.', {
        reason: 'unauthenticated',
      });
    }

    const nowMs = nowFn();
    await consumeRateLimit(db, `generate_${uid}`, {
      nowMs,
      maxAttempts: rateLimitConfig.maxAttempts,
      windowMs: rateLimitConfig.windowMs,
      HttpsErrorImpl,
    });

    const data = (request && request.data) || {};
    let familyId = typeof data.familyId === 'string' ? data.familyId.trim() : '';
    if (!familyId) {
      const userSnap = await db.collection('users').doc(uid).get();
      if (userSnap.exists) {
        const rawFamId = (userSnap.data() || {}).familyId;
        if (typeof rawFamId === 'string') {
          familyId = rawFamId.trim();
        }
      }
    }

    if (!familyId) {
      throw new HttpsErrorImpl('not-found', 'Family not found.', {
        reason: 'family-not-found',
      });
    }

    const expiresAtMs = nowMs + INVITE_TTL_MS;

    const created = await db.runTransaction(async (tx) => {
      const familyRef = db.collection('families').doc(familyId);
      const famSnap = await tx.get(familyRef);
      if (!famSnap.exists) {
        throw new HttpsErrorImpl('not-found', 'Family not found.', {
          reason: 'family-not-found',
        });
      }

      const famData = famSnap.data() || {};
      if (famData.deletionInProgress === true) {
        throw new HttpsErrorImpl(
          'failed-precondition',
          'Family is being deleted.',
          { reason: 'family-not-found' }
        );
      }
      const ownerId =
        (typeof famData.ownerId === 'string' && famData.ownerId.trim()) ||
        (typeof famData.createdBy === 'string' && famData.createdBy.trim()) ||
        '';
      if (ownerId !== uid) {
        throw new HttpsErrorImpl(
          'permission-denied',
          'Only the family owner can generate invite codes.',
          { reason: 'permission-denied' }
        );
      }

      // Collect any previous active or legacy permanent code docs to revoke.
      const codesToCheck = new Set();
      const prevActive = normalizeInviteCode(famData.activeInviteCode);
      if (prevActive) codesToCheck.add(prevActive);
      const prevLegacy = normalizeInviteCode(famData.inviteCode);
      if (prevLegacy) codesToCheck.add(prevLegacy);

      const prevInviteRefsAndSnaps = [];
      for (const prevCode of codesToCheck) {
        const prevRef = db.collection('familyInvites').doc(prevCode);
        const prevSnap = await tx.get(prevRef);
        prevInviteRefsAndSnaps.push({ prevRef, prevSnap });
      }

      // Pick a non-colliding cryptographically random 10-character code.
      let chosenCode = '';
      let chosenRef = null;
      for (let attempt = 0; attempt < 5; attempt++) {
        const candidate = normalizeInviteCode(generateCode());
        if (!isValidInviteCodeFormat(candidate) || codesToCheck.has(candidate)) {
          continue;
        }
        const candidateRef = db.collection('familyInvites').doc(candidate);
        const candidateSnap = await tx.get(candidateRef);
        if (!candidateSnap.exists) {
          chosenCode = candidate;
          chosenRef = candidateRef;
          break;
        }
      }

      if (!chosenCode || !chosenRef) {
        throw new HttpsErrorImpl(
          'internal',
          'Could not generate a unique invite code. Please retry.',
          { reason: 'generation-failed' }
        );
      }

      for (const { prevRef, prevSnap } of prevInviteRefsAndSnaps) {
        if (!prevSnap.exists) continue;
        const prevData = prevSnap.data() || {};
        if (prevData.status !== 'used' && prevData.status !== 'revoked') {
          tx.update(prevRef, {
            status: 'revoked',
            revokedAtMs: nowMs,
            revokedBy: uid,
            updatedAtMs: nowMs,
          });
        }
      }

      tx.set(chosenRef, {
        code: chosenCode,
        familyId,
        ownerId: uid,
        createdBy: uid,
        status: 'active',
        createdAtMs: nowMs,
        expiresAtMs,
        usedBy: null,
        usedAtMs: null,
        revokedAtMs: null,
      });

      tx.update(familyRef, {
        activeInviteCode: chosenCode,
        activeInviteExpiresAtMs: expiresAtMs,
        updatedAtMs: nowMs,
      });

      return {
        code: chosenCode,
        familyId,
        expiresAtMs,
        ttlMs: INVITE_TTL_MS,
      };
    });

    return created;
  };
}

function createRedeemFamilyInviteHandler({
  db,
  nowFn = () => Date.now(),
  rateLimitConfig = DEFAULT_REDEEM_RATE_LIMIT,
  recomputeEntitlement = recomputeFamilyEntitlement,
  getApiKey = () => undefined,
  getEntitlementEnvironment = () => 'PRODUCTION',
  HttpsErrorImpl = getHttpsErrorClass(),
}) {
  return async (request) => {
    const authCtx = request && request.auth;
    const uid = authCtx && typeof authCtx.uid === 'string' ? authCtx.uid.trim() : '';
    if (!uid) {
      throw new HttpsErrorImpl('unauthenticated', 'Authentication required.', {
        reason: 'unauthenticated',
      });
    }

    const nowMs = nowFn();
    await consumeRateLimit(db, `redeem_${uid}`, {
      nowMs,
      maxAttempts: rateLimitConfig.maxAttempts,
      windowMs: rateLimitConfig.windowMs,
      HttpsErrorImpl,
    });

    const data = (request && request.data) || {};
    const code = normalizeInviteCode(data.code);
    if (!isValidInviteCodeFormat(code)) {
      throw new HttpsErrorImpl('invalid-argument', 'Invalid invite code.', {
        reason: 'invite-invalid',
      });
    }

    const rawRole = typeof data.familyRole === 'string' ? data.familyRole.trim() : '';
    const sanitizedFamilyRole =
      rawRole.length > 0 && rawRole.length <= 64 ? rawRole : null;

    const joined = await db.runTransaction(async (tx) => {
      const inviteRef = db.collection('familyInvites').doc(code);
      const userRef = db.collection('users').doc(uid);

      const [inviteSnap, userSnap] = await Promise.all([
        tx.get(inviteRef),
        tx.get(userRef),
      ]);

      if (!inviteSnap.exists) {
        throw new HttpsErrorImpl('not-found', 'Invite code not found.', {
          reason: 'invite-invalid',
        });
      }

      const inviteData = inviteSnap.data() || {};
      const usedBy =
        typeof inviteData.usedBy === 'string' ? inviteData.usedBy.trim() : '';
      if (inviteData.status === 'used' || usedBy.length > 0) {
        throw new HttpsErrorImpl(
          'failed-precondition',
          'Invite code has already been used.',
          { reason: 'invite-used' }
        );
      }

      if (inviteData.status === 'revoked') {
        throw new HttpsErrorImpl(
          'failed-precondition',
          'Invite code has been invalidated.',
          { reason: 'invite-revoked' }
        );
      }

      const expiresAtMs = Number(inviteData.expiresAtMs);
      if (!Number.isFinite(expiresAtMs) || expiresAtMs <= nowMs) {
        throw new HttpsErrorImpl(
          'failed-precondition',
          'Invite code has expired.',
          { reason: 'invite-expired' }
        );
      }

      if (inviteData.status !== 'active') {
        throw new HttpsErrorImpl('failed-precondition', 'Invite code is invalid.', {
          reason: 'invite-invalid',
        });
      }

      const familyId =
        typeof inviteData.familyId === 'string' ? inviteData.familyId.trim() : '';
      if (!familyId) {
        throw new HttpsErrorImpl('not-found', 'Invite target family missing.', {
          reason: 'invite-invalid',
        });
      }

      const familyRef = db.collection('families').doc(familyId);
      const familySnap = await tx.get(familyRef);
      if (!familySnap.exists) {
        throw new HttpsErrorImpl('not-found', 'Family no longer exists.', {
          reason: 'invite-invalid',
        });
      }

      const famData = familySnap.data() || {};
      const currentMembers = normalizeMemberUids(famData.memberUids);
      if (famData.deletionInProgress === true || currentMembers.length === 0) {
        throw new HttpsErrorImpl(
          'failed-precondition',
          'Family is no longer accepting invitations.',
          { reason: 'invite-invalid' }
        );
      }
      if (currentMembers.includes(uid)) {
        throw new HttpsErrorImpl(
          'already-exists',
          'User is already a member of this family.',
          { reason: 'already-member' }
        );
      }

      const existingUserFamilyId =
        userSnap.exists && typeof (userSnap.data() || {}).familyId === 'string'
          ? (userSnap.data() || {}).familyId.trim()
          : '';
      if (existingUserFamilyId && existingUserFamilyId !== familyId) {
        throw new HttpsErrorImpl(
          'failed-precondition',
          'User is already a member of another family.',
          { reason: 'already-in-family' }
        );
      }

      const nextMembers = [...currentMembers, uid];
      const currentIds = normalizeMemberUids(famData.memberIds);
      const nextIds = currentIds.length > 0
        ? Array.from(new Set([...currentIds, uid]))
        : nextMembers;

      tx.update(inviteRef, {
        status: 'used',
        usedBy: uid,
        usedAtMs: nowMs,
        updatedAtMs: nowMs,
      });

      const familyUpdates = {
        memberUids: nextMembers,
        memberIds: nextIds,
        updatedAtMs: nowMs,
      };
      if (normalizeInviteCode(famData.activeInviteCode) === code) {
        familyUpdates.activeInviteCode = null;
        familyUpdates.activeInviteExpiresAtMs = null;
      }
      tx.update(familyRef, familyUpdates);

      const userUpdates = {
        uid,
        familyId,
        role: 'member',
        updatedAtMs: nowMs,
      };
      if (sanitizedFamilyRole) {
        userUpdates.familyRole = sanitizedFamilyRole;
      }
      tx.set(userRef, userUpdates, { merge: true });

      const familyName =
        (typeof famData.familyName === 'string' && famData.familyName) ||
        (typeof famData.name === 'string' && famData.name) ||
        '';

      return { familyId, familyName };
    });

    let apiKey = null;
    try {
      apiKey = getApiKey ? getApiKey() : null;
    } catch (_) {
      apiKey = null;
    }

    let entitlementEnvironment = 'PRODUCTION';
    try {
      entitlementEnvironment = getEntitlementEnvironment
        ? getEntitlementEnvironment()
        : 'PRODUCTION';
    } catch (_) {
      entitlementEnvironment = 'PRODUCTION';
    }

    try {
      await recomputeEntitlement(db, joined.familyId, {
        nowFn,
        apiKey,
        entitlementEnvironment,
      });
    } catch (err) {
      // Membership commit already succeeded; onFamilyMembershipWritten acts as async backup.
      console.error('[FamilyInvites] recomputeEntitlement failed after redeem:', err);
    }

    return {
      status: 'joined',
      familyId: joined.familyId,
      familyName: joined.familyName,
    };
  };
}

module.exports = {
  INVITE_CODE_LENGTH,
  INVITE_TTL_MS,
  INVITE_ALPHABET,
  DEFAULT_GENERATE_RATE_LIMIT,
  DEFAULT_REDEEM_RATE_LIMIT,
  FallbackHttpsError,
  generateSecureInviteCode,
  normalizeInviteCode,
  isValidInviteCodeFormat,
  consumeRateLimit,
  createGenerateFamilyInviteHandler,
  createRedeemFamilyInviteHandler,
};
