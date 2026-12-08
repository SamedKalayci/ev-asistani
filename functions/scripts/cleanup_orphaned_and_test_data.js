'use strict';

/**
 * Reusable Production Cleanup Script for Ev Asistanı (ev-asistani-1).
 *
 * Strictly DRY-RUN by default (read-only).
 * Destructive execution requires:
 *   --apply
 *   --confirm-project=ev-asistani-1
 *   --backup-file=<path>
 *   and explicit phase/UID flags (--phase-a, --phase-a-shared-uids=..., --phase-b, --phase-c, --phase-d-uids=...)
 *
 * Usage:
 *   node functions/scripts/cleanup_orphaned_and_test_data.js
 */

const fs = require('node:fs');
const path = require('node:path');
const { initializeApp } = require('firebase-admin/app');
const { getAuth } = require('firebase-admin/auth');
const { getFirestore } = require('firebase-admin/firestore');
const { getStorage } = require('firebase-admin/storage');

const { executeAccountDeletion } = require('../src/account_deletion');
const { parseAllowedUidSet, recomputeFamilyEntitlement } = require('../src/family_entitlement_sync');

const EXPECTED_PROJECT_ID = 'ev-asistani-1';
const STORAGE_BUCKET_CANDIDATES = [
  'ev-asistani-1.firebasestorage.app',
  'ev-asistani-1.appspot.com',
];
const PROTECTED_FAMILY_NAMES = Object.freeze(new Set(['canım evim', 'canim evim']));

function normalizeString(v) {
  return typeof v === 'string' ? v.trim() : '';
}

function normalizeFamilyName(raw) {
  return normalizeString(raw).toLocaleLowerCase('tr-TR');
}

function normalizeUidArray(raw) {
  if (!Array.isArray(raw)) return [];
  return Array.from(
    new Set(
      raw
        .filter((x) => typeof x === 'string' && x.trim().length > 0)
        .map((x) => x.trim())
    )
  );
}

function parseCsvFlag(argv, prefix) {
  const values = [];
  for (const arg of argv) {
    if (arg.startsWith(prefix)) {
      const raw = arg.slice(prefix.length);
      for (const item of raw.split(',')) {
        const trimmed = item.trim();
        if (trimmed) values.push(trimmed);
      }
    }
  }
  return Array.from(new Set(values));
}

function parseArgs(argv) {
  const args = Array.isArray(argv) ? argv : [];
  let confirmProject = '';
  let backupFile = '';
  for (const arg of args) {
    if (arg.startsWith('--confirm-project=')) {
      confirmProject = arg.slice('--confirm-project='.length).trim();
    } else if (arg.startsWith('--backup-file=')) {
      backupFile = arg.slice('--backup-file='.length).trim();
    }
  }
  return {
    apply: args.includes('--apply'),
    confirmProject,
    backupFile,
    phaseA: args.includes('--phase-a'),
    phaseASharedUids: parseCsvFlag(args, '--phase-a-shared-uids='),
    phaseB: args.includes('--phase-b'),
    phaseC: args.includes('--phase-c'),
    phaseDUids: parseCsvFlag(args, '--phase-d-uids='),
  };
}

function isProtectedFamilyData(familyData) {
  if (!familyData || typeof familyData !== 'object') return false;
  const nameA = normalizeFamilyName(familyData.familyName);
  const nameB = normalizeFamilyName(familyData.name);
  return PROTECTED_FAMILY_NAMES.has(nameA) || PROTECTED_FAMILY_NAMES.has(nameB);
}

function isSubscriptionActive(subData, nowMs) {
  if (!subData || typeof subData !== 'object') return false;
  if (subData.isActive !== true) return false;
  if (subData.expiresAtMs === null || subData.expiresAtMs === undefined) return true;
  const exp = Number(subData.expiresAtMs);
  return Number.isFinite(exp) && exp > nowMs;
}

async function listAllAuthUsers(auth) {
  if (typeof auth.listUsers !== 'function') return [];
  const users = [];
  let nextPageToken;
  do {
    const res = await auth.listUsers(1000, nextPageToken);
    if (res && Array.isArray(res.users)) {
      users.push(...res.users);
    }
    nextPageToken = res && res.pageToken;
  } while (nextPageToken);
  return users;
}

async function listBucketFilesSafe(bucket) {
  if (!bucket || typeof bucket.getFiles !== 'function') return [];
  try {
    if (typeof bucket.exists === 'function') {
      const [exists] = await bucket.exists();
      if (!exists) return [];
    }
    const [files] = await bucket.getFiles({ autoPaginate: true });
    return Array.isArray(files) ? files : [];
  } catch (_) {
    return [];
  }
}

async function resolveStorageBucket(storage) {
  if (!storage || typeof storage.bucket !== 'function') return null;
  for (const name of STORAGE_BUCKET_CANDIDATES) {
    try {
      const b = storage.bucket(name);
      if (typeof b.exists === 'function') {
        const [exists] = await b.exists();
        if (!exists) continue;
      }
      return b;
    } catch (_) {}
  }
  return storage.bucket(STORAGE_BUCKET_CANDIDATES[0]);
}

async function collectDocsList(colRef) {
  const snap = await colRef.get();
  return snap && Array.isArray(snap.docs) ? snap.docs : [];
}

async function listFamilySubcollectionsInfo(familyRef) {
  if (typeof familyRef.listCollections !== 'function') {
    return { subcollections: {}, totalSubDocs: 0 };
  }
  const subcols = await familyRef.listCollections();
  const subcollections = {};
  let totalSubDocs = 0;
  for (const sc of subcols) {
    let cnt = 0;
    if (typeof sc.count === 'function') {
      cnt = (await sc.count().get()).data().count;
    } else {
      const s = await sc.get();
      cnt = Array.isArray(s.docs) ? s.docs.length : 0;
    }
    subcollections[sc.id] = cnt;
    totalSubDocs += cnt;
  }
  return { subcollections, totalSubDocs };
}

/**
 * Inspects Auth, Firestore, and Storage read-only and produces a deterministic,
 * safety-checked multi-phase cleanup plan without mutating any data.
 */
async function analyzeCleanupTargets({
  db,
  auth,
  bucket,
  options = parseArgs([]),
  nowFn = () => Date.now(),
}) {
  const nowMs = nowFn();
  const authUsers = await listAllAuthUsers(auth);
  const authByUid = new Map();

  for (const u of authUsers) {
    const providers = Array.isArray(u.providerData)
      ? u.providerData.map((p) => p && p.providerId).filter(Boolean)
      : [];
    const isStrictlyAnonymous = providers.length === 0;
    authByUid.set(u.uid, {
      uid: u.uid,
      email: u.email || null,
      displayName: u.displayName || null,
      providers,
      isStrictlyAnonymous,
      creationTime: u.metadata ? u.metadata.creationTime : null,
      lastSignInTime: u.metadata ? u.metadata.lastSignInTime : null,
    });
  }

  const [
    userDocs,
    familyDocs,
    subDocs,
    entitlementDocs,
    inviteDocs,
    rateLimitDocs,
    deletionJobDocs,
    webhookDocs,
    storageFiles,
  ] = await Promise.all([
    collectDocsList(db.collection('users')),
    collectDocsList(db.collection('families')),
    collectDocsList(db.collection('subscriptionStates')),
    collectDocsList(db.collection('familyEntitlements')),
    collectDocsList(db.collection('familyInvites')),
    collectDocsList(db.collection('inviteRateLimits')),
    collectDocsList(db.collection('accountDeletionJobs')),
    collectDocsList(db.collection('revenueCatWebhookEvents')),
    listBucketFilesSafe(bucket),
  ]);

  const userByUid = new Map();
  for (const d of userDocs) userByUid.set(d.id, d.data() || {});

  const familyById = new Map();
  const familySubInfo = new Map();
  for (const d of familyDocs) {
    familyById.set(d.id, d.data() || {});
    if (d.ref) {
      familySubInfo.set(d.id, await listFamilySubcollectionsInfo(d.ref));
    } else {
      familySubInfo.set(d.id, { subcollections: {}, totalSubDocs: 0 });
    }
  }

  const activeSubUids = new Set();
  const subsByUid = new Map();
  for (const d of subDocs) {
    const data = d.data() || {};
    const uid =
      normalizeString(data.uid) ||
      (d.id.startsWith('production_')
        ? d.id.slice('production_'.length)
        : d.id.startsWith('sandbox_')
          ? d.id.slice('sandbox_'.length)
          : '');
    if (!subsByUid.has(uid)) subsByUid.set(uid, []);
    subsByUid.get(uid).push({ docId: d.id, data });
    if (uid && isSubscriptionActive(data, nowMs)) {
      activeSubUids.add(uid);
    }
  }

  const completedDeletionUids = new Set();
  for (const d of deletionJobDocs) {
    const data = d.data() || {};
    if (data.status === 'completed') {
      completedDeletionUids.add(d.id);
    }
  }

  // Protected families & accounts
  const protectedFamilyIds = new Set();
  const protectedFamilyDetails = [];
  const protectedAccountUids = new Set();
  const protectedAccountDetails = [];

  for (const [fid, fData] of familyById.entries()) {
    const members = normalizeUidArray(fData.memberUids);
    const hasActiveSubscriber = members.some((m) => activeSubUids.has(m));
    const isNamedProtected = isProtectedFamilyData(fData);
    if (isNamedProtected || hasActiveSubscriber) {
      protectedFamilyIds.add(fid);
      protectedFamilyDetails.push({
        familyId: fid,
        familyName: fData.familyName || fData.name || null,
        memberUids: members,
        reason: isNamedProtected
          ? 'protected_family_name'
          : 'active_pro_member_family',
      });
    }
  }

  for (const [uid, authUser] of authByUid.entries()) {
    const uDoc = userByUid.get(uid) || {};
    const fid = normalizeString(uDoc.familyId);
    const reasons = [];
    if (!authUser.isStrictlyAnonymous) reasons.push('registered_account');
    if (activeSubUids.has(uid)) reasons.push('active_subscription');
    if (fid && protectedFamilyIds.has(fid)) reasons.push('member_of_protected_family');

    if (reasons.length > 0) {
      protectedAccountUids.add(uid);
      protectedAccountDetails.push({
        uid,
        email: authUser.email,
        displayName: authUser.displayName || uDoc.name || null,
        providers: authUser.providers,
        familyId: fid || null,
        reasons,
      });
    }
  }

  // Identify families associated with each UID
  function getAssociatedFamilyIds(uid) {
    const ids = new Set();
    for (const [fid, fData] of familyById.entries()) {
      const m1 = normalizeUidArray(fData.memberUids);
      const m2 = normalizeUidArray(fData.memberIds);
      if (
        m1.includes(uid) ||
        m2.includes(uid) ||
        fData.ownerId === uid ||
        fData.createdBy === uid
      ) {
        ids.add(fid);
      }
    }
    const uDoc = userByUid.get(uid);
    if (uDoc && normalizeString(uDoc.familyId) && familyById.has(normalizeString(uDoc.familyId))) {
      ids.add(normalizeString(uDoc.familyId));
    }
    return Array.from(ids);
  }

  // ── Phase C: Shared Family Repairs (analyze first so we know which families survive vs empty)
  const phaseCFamilyRepairs = [];
  const authLessUsersHandledInPhaseC = new Set();

  for (const [fid, fData] of familyById.entries()) {
    const mUids = normalizeUidArray(fData.memberUids);
    const mIds = normalizeUidArray(fData.memberIds);
    const allListed = Array.from(new Set([...mUids, ...mIds]));
    const validAuthMembers = allListed.filter((m) => authByUid.has(m));
    const invalidMembers = allListed.filter((m) => !authByUid.has(m));

    if (validAuthMembers.length === 0) {
      // Handled as empty/dead family in Phase B (or anonymous cleanup if members were removed).
      continue;
    }

    const currentOwner = normalizeString(fData.ownerId) || normalizeString(fData.createdBy);
    const ownerValid =
      Boolean(currentOwner) &&
      authByUid.has(currentOwner) &&
      validAuthMembers.includes(currentOwner);
    const nextOwnerUid = ownerValid ? currentOwner : validAuthMembers[0];
    const memberArrayMismatch =
      JSON.stringify(mUids.slice().sort()) !== JSON.stringify(validAuthMembers.slice().sort()) ||
      JSON.stringify(mIds.slice().sort()) !== JSON.stringify(validAuthMembers.slice().sort());
    const nextOwnerDoc = userByUid.get(nextOwnerUid) || null;
    const ownerRoleNeedsUpdate = !ownerValid && nextOwnerDoc && nextOwnerDoc.role !== 'owner';

    if (invalidMembers.length > 0 || !ownerValid || memberArrayMismatch || ownerRoleNeedsUpdate) {
      for (const invUid of invalidMembers) {
        if (userByUid.has(invUid)) {
          authLessUsersHandledInPhaseC.add(invUid);
        }
      }
      const subInfo = familySubInfo.get(fid) || { subcollections: {}, totalSubDocs: 0 };
      const hasRegisteredMember = validAuthMembers.some(
        (m) => authByUid.get(m) && !authByUid.get(m).isStrictlyAnonymous
      );
      phaseCFamilyRepairs.push({
        familyId: fid,
        familyName: fData.familyName || fData.name || null,
        hasRegisteredMember,
        isProtected: protectedFamilyIds.has(fid),
        removeInvalidMembers: invalidMembers,
        remainingValidMembers: validAuthMembers,
        previousOwnerId: currentOwner || null,
        nextOwnerId: nextOwnerUid,
        ownerRoleNeedsUpdate,
        preservedSubDocs: subInfo.totalSubDocs,
      });
    }
  }

  // ── Phase A: Anonymous Test Accounts ────────────────────────────────────────
  const phaseASafeAccounts = [];
  const phaseAFlaggedSharedAccounts = [];
  const skippedRecords = [];

  for (const [uid, authUser] of authByUid.entries()) {
    if (!authUser.isStrictlyAnonymous) continue;

    if (activeSubUids.has(uid)) {
      phaseAFlaggedSharedAccounts.push({
        uid,
        reason: 'has_active_subscription',
        familyIds: getAssociatedFamilyIds(uid),
        creationTime: authUser.creationTime,
        lastSignInTime: authUser.lastSignInTime,
      });
      skippedRecords.push({ uid, type: 'auth_anonymous', reason: 'active_subscription_protected' });
      continue;
    }

    const assocFamilyIds = getAssociatedFamilyIds(uid);
    const sharedReasons = [];
    for (const fid of assocFamilyIds) {
      const fData = familyById.get(fid) || {};
      const members = Array.from(
        new Set([...normalizeUidArray(fData.memberUids), ...normalizeUidArray(fData.memberIds)])
      );
      const validMembers = members.filter((m) => authByUid.has(m));
      if (isProtectedFamilyData(fData)) {
        sharedReasons.push(`protected_family:${fid}`);
      }
      if (validMembers.some((m) => activeSubUids.has(m))) {
        sharedReasons.push(`active_subscriber_in_family:${fid}`);
      }
      if (validMembers.some((m) => authByUid.get(m) && !authByUid.get(m).isStrictlyAnonymous)) {
        sharedReasons.push(`registered_member_in_family:${fid}`);
      }
    }

    const hasUserDoc = userByUid.has(uid);
    if (sharedReasons.length > 0) {
      phaseAFlaggedSharedAccounts.push({
        uid,
        hasUserDoc,
        familyIds: assocFamilyIds,
        reasons: sharedReasons,
        creationTime: authUser.creationTime,
        lastSignInTime: authUser.lastSignInTime,
      });
    } else {
      phaseASafeAccounts.push({
        uid,
        hasUserDoc,
        familyIds: assocFamilyIds,
        creationTime: authUser.creationTime,
        lastSignInTime: authUser.lastSignInTime,
      });
    }
  }

  const phaseASet = new Set(phaseASafeAccounts.map((a) => a.uid));
  const phaseASharedApprovedSet = new Set(options.phaseASharedUids || []);
  const phaseDApprovedSet = new Set(options.phaseDUids || []);

  // Validate Phase D explicit UIDs strictly (registered only, never protected families/PRO)
  const phaseDApprovedTargets = [];
  for (const uid of phaseDApprovedSet) {
    const authUser = authByUid.get(uid);
    if (!authUser) {
      skippedRecords.push({ uid, type: 'phase_d_uid', reason: 'auth_account_not_found' });
      continue;
    }
    if (authUser.isStrictlyAnonymous) {
      skippedRecords.push({ uid, type: 'phase_d_uid', reason: 'is_anonymous_use_phase_a' });
      continue;
    }
    if (activeSubUids.has(uid)) {
      skippedRecords.push({ uid, type: 'phase_d_uid', reason: 'active_pro_subscriber_protected' });
      continue;
    }
    const assocFamilies = getAssociatedFamilyIds(uid);
    if (assocFamilies.some((fid) => protectedFamilyIds.has(fid))) {
      skippedRecords.push({ uid, type: 'phase_d_uid', reason: 'member_of_protected_family' });
      continue;
    }
    phaseDApprovedTargets.push({
      uid,
      email: authUser.email,
      displayName: authUser.displayName,
      providers: authUser.providers,
      familyIds: assocFamilies,
      creationTime: authUser.creationTime,
      lastSignInTime: authUser.lastSignInTime,
    });
  }

  // Validate Phase A shared explicit opt-ins
  const phaseASharedApprovedTargets = [];
  for (const uid of phaseASharedApprovedSet) {
    const authUser = authByUid.get(uid);
    if (!authUser || !authUser.isStrictlyAnonymous) {
      skippedRecords.push({ uid, type: 'phase_a_shared_uid', reason: 'not_strictly_anonymous_or_missing' });
      continue;
    }
    if (activeSubUids.has(uid)) {
      skippedRecords.push({ uid, type: 'phase_a_shared_uid', reason: 'active_pro_subscriber_protected' });
      continue;
    }
    phaseASharedApprovedTargets.push(uid);
  }

  // Track which families become empty if Phase A runs (anonymous-only families)
  const phaseAAnonymousOnlyFamilies = [];
  for (const [fid, fData] of familyById.entries()) {
    const members = Array.from(
      new Set([...normalizeUidArray(fData.memberUids), ...normalizeUidArray(fData.memberIds)])
    );
    const validMembers = members.filter((m) => authByUid.has(m));
    if (validMembers.length === 0) continue;
    if (validMembers.every((m) => phaseASet.has(m))) {
      const subInfo = familySubInfo.get(fid) || { subcollections: {}, totalSubDocs: 0 };
      phaseAAnonymousOnlyFamilies.push({
        familyId: fid,
        familyName: fData.familyName || fData.name || null,
        validMemberCount: validMembers.length,
        invalidMemberCount: members.length - validMembers.length,
        totalSubDocs: subInfo.totalSubDocs,
      });
    }
  }

  // ── Phase B: Strictly Orphaned Records ──────────────────────────────────────
  const phaseBStandaloneOrphanedUsers = [];
  for (const [uid, uData] of userByUid.entries()) {
    if (authByUid.has(uid)) continue;
    if (authLessUsersHandledInPhaseC.has(uid)) continue;
    phaseBStandaloneOrphanedUsers.push({
      uid,
      email: uData.email || null,
      familyId: uData.familyId || null,
    });
  }

  const phaseBEmptyFamilies = [];
  const emptyFamilyIdSet = new Set();
  for (const [fid, fData] of familyById.entries()) {
    const members = Array.from(
      new Set([...normalizeUidArray(fData.memberUids), ...normalizeUidArray(fData.memberIds)])
    );
    const validMembers = members.filter((m) => authByUid.has(m));
    if (validMembers.length === 0 && !protectedFamilyIds.has(fid)) {
      const subInfo = familySubInfo.get(fid) || { subcollections: {}, totalSubDocs: 0 };
      emptyFamilyIdSet.add(fid);
      phaseBEmptyFamilies.push({
        familyId: fid,
        familyName: fData.familyName || fData.name || null,
        rawMemberCount: members.length,
        totalSubDocs: subInfo.totalSubDocs,
      });
    }
  }

  const phaseBOrphanedSubscriptions = [];
  for (const d of subDocs) {
    const data = d.data() || {};
    const uid =
      normalizeString(data.uid) ||
      (d.id.startsWith('production_')
        ? d.id.slice('production_'.length)
        : d.id.startsWith('sandbox_')
          ? d.id.slice('sandbox_'.length)
          : '');
    if (!uid || !authByUid.has(uid)) {
      if (isSubscriptionActive(data, nowMs)) {
        skippedRecords.push({ docId: d.id, type: 'subscriptionState', reason: 'active_subscription_preserved' });
        continue;
      }
      phaseBOrphanedSubscriptions.push({
        docId: d.id,
        uid: uid || null,
        environment: data.environment || null,
        lastEventType: data.lastEventType || null,
        reason: completedDeletionUids.has(uid) ? 'recreated_after_deletion' : 'no_auth_account',
      });
    }
  }

  const phaseBOrphanedEntitlements = [];
  for (const d of entitlementDocs) {
    if (!familyById.has(d.id) || emptyFamilyIdSet.has(d.id)) {
      phaseBOrphanedEntitlements.push({
        familyId: d.id,
        reason: !familyById.has(d.id) ? 'family_missing' : 'empty_family',
      });
    }
  }

  const phaseBOrphanedRateLimits = [];
  for (const d of rateLimitDocs) {
    const uid = d.id.startsWith('generate_')
      ? d.id.slice('generate_'.length)
      : d.id.startsWith('redeem_')
        ? d.id.slice('redeem_'.length)
        : '';
    if (!uid || !authByUid.has(uid)) {
      phaseBOrphanedRateLimits.push({ docId: d.id, uid: uid || null });
    }
  }

  const phaseBInvalidOrphanedInvites = [];
  for (const d of inviteDocs) {
    const data = d.data() || {};
    const fid = normalizeString(data.familyId);
    const owner = normalizeString(data.ownerId);
    if (!fid || !familyById.has(fid) || emptyFamilyIdSet.has(fid)) {
      phaseBInvalidOrphanedInvites.push({
        code: d.id,
        familyId: fid || null,
        reason: !fid || !familyById.has(fid) ? 'family_missing' : 'empty_family',
      });
    } else if (data.status === 'revoked' || data.status === 'used') {
      phaseBInvalidOrphanedInvites.push({
        code: d.id,
        familyId: fid,
        reason: `historical_${data.status}_invite`,
      });
    } else if (data.status === 'active' && Number.isFinite(Number(data.expiresAtMs)) && Number(data.expiresAtMs) <= nowMs) {
      phaseBInvalidOrphanedInvites.push({
        code: d.id,
        familyId: fid,
        reason: 'expired_active_invite',
      });
    } else if (owner && !authByUid.has(owner) && !protectedFamilyIds.has(fid)) {
      // Note: legacy invites for repaired families in Phase C can have ownerId updated if kept,
      // while invites owned by deleted users on families without legitimate surviving needs are flagged clearly.
      const famRepair = phaseCFamilyRepairs.find((r) => r.familyId === fid);
      if (!famRepair) {
        phaseBInvalidOrphanedInvites.push({
          code: d.id,
          familyId: fid,
          reason: 'missing_auth_owner',
        });
      }
    }
  }

  const phaseBTestWebhookEvents = [];
  for (const d of webhookDocs) {
    const data = d.data() || {};
    if (data.eventType === 'TEST') {
      phaseBTestWebhookEvents.push({ eventId: d.id });
    }
  }

  const phaseBOrphanedStorageFiles = [];
  for (const f of storageFiles) {
    const filePath = f.name || '';
    const size = Number((f.metadata && f.metadata.size) || f.size) || 0;
    if (filePath.startsWith('users/')) {
      const uid = filePath.split('/')[1] || '';
      if (!uid || !authByUid.has(uid) || !userByUid.has(uid)) {
        phaseBOrphanedStorageFiles.push({ path: filePath, ownerUid: uid, size, reason: 'missing_auth_or_user_doc' });
      }
    } else if (filePath.startsWith('families/')) {
      const fid = filePath.split('/')[1] || '';
      if (!fid || !familyById.has(fid) || emptyFamilyIdSet.has(fid)) {
        phaseBOrphanedStorageFiles.push({
          path: filePath,
          familyId: fid,
          size,
          reason: !fid || !familyById.has(fid) ? 'missing_family' : 'empty_family',
        });
      }
    }
  }

  // Compute Current vs Expected Record Counts (projecting Phases A + B + C + approved Phase D)
  const allDeletedAuthUidsPreview = new Set([
    ...phaseASafeAccounts.map((a) => a.uid),
    ...phaseASharedApprovedTargets,
    ...phaseDApprovedTargets.map((a) => a.uid),
  ]);

  const deletedFamilyIdsByPhases = new Set(emptyFamilyIdSet);
  for (const [fid, fData] of familyById.entries()) {
    const validMembers = Array.from(
      new Set([...normalizeUidArray(fData.memberUids), ...normalizeUidArray(fData.memberIds)])
    ).filter((m) => authByUid.has(m));
    if (validMembers.length > 0 && validMembers.every((m) => allDeletedAuthUidsPreview.has(m))) {
      deletedFamilyIdsByPhases.add(fid);
    }
  }

  const deletedUserDocIds = new Set();
  for (const u of phaseASafeAccounts) if (u.hasUserDoc) deletedUserDocIds.add(u.uid);
  for (const uid of phaseASharedApprovedTargets) if (userByUid.has(uid)) deletedUserDocIds.add(uid);
  for (const a of phaseDApprovedTargets) if (userByUid.has(a.uid)) deletedUserDocIds.add(a.uid);
  for (const u of phaseBStandaloneOrphanedUsers) deletedUserDocIds.add(u.uid);
  for (const uid of authLessUsersHandledInPhaseC) deletedUserDocIds.add(uid);

  const deletedSubDocIds = new Set(phaseBOrphanedSubscriptions.map((s) => s.docId));
  for (const uid of allDeletedAuthUidsPreview) {
    for (const s of subsByUid.get(uid) || []) deletedSubDocIds.add(s.docId);
  }

  const deletedRateLimitDocIds = new Set(phaseBOrphanedRateLimits.map((r) => r.docId));
  for (const uid of allDeletedAuthUidsPreview) {
    for (const d of rateLimitDocs) {
      if (d.id === `generate_${uid}` || d.id === `redeem_${uid}`) deletedRateLimitDocIds.add(d.id);
    }
  }

  const deletedInviteCodes = new Set(phaseBInvalidOrphanedInvites.map((i) => i.code));
  for (const d of inviteDocs) {
    const fid = normalizeString((d.data() || {}).familyId);
    if (fid && deletedFamilyIdsByPhases.has(fid)) deletedInviteCodes.add(d.id);
  }

  const deletedEntitlementIds = new Set(phaseBOrphanedEntitlements.map((e) => e.familyId));
  for (const fid of deletedFamilyIdsByPhases) {
    if (entitlementDocs.some((e) => e.id === fid)) deletedEntitlementIds.add(fid);
  }

  const deletedStoragePaths = new Set(phaseBOrphanedStorageFiles.map((f) => f.path));
  for (const f of storageFiles) {
    const p = f.name || '';
    if (p.startsWith('users/') && allDeletedAuthUidsPreview.has(p.split('/')[1] || '')) {
      deletedStoragePaths.add(p);
    } else if (p.startsWith('families/') && deletedFamilyIdsByPhases.has(p.split('/')[1] || '')) {
      deletedStoragePaths.add(p);
    }
  }

  const expectedRemainingUsersAfterDeletionJobs =
    deletionJobDocs.length +
    Array.from(allDeletedAuthUidsPreview).filter(
      (uid) => !deletionJobDocs.some((d) => d.id === uid)
    ).length;

  const currentCounts = {
    authUsers: authUsers.length,
    authAnonymous: Array.from(authByUid.values()).filter((u) => u.isStrictlyAnonymous).length,
    authRegistered: Array.from(authByUid.values()).filter((u) => !u.isStrictlyAnonymous).length,
    usersDocs: userDocs.length,
    families: familyDocs.length,
    familyEntitlements: entitlementDocs.length,
    subscriptionStates: subDocs.length,
    familyInvites: inviteDocs.length,
    inviteRateLimits: rateLimitDocs.length,
    accountDeletionJobs: deletionJobDocs.length,
    revenueCatWebhookEvents: webhookDocs.length,
    storageFiles: storageFiles.length,
  };

  const expectedRemainingCounts = {
    authUsers: currentCounts.authUsers - allDeletedAuthUidsPreview.size,
    authAnonymous:
      currentCounts.authAnonymous -
      (phaseASafeAccounts.length + phaseASharedApprovedTargets.length),
    authRegistered: currentCounts.authRegistered - phaseDApprovedTargets.length,
    usersDocs: currentCounts.usersDocs - deletedUserDocIds.size,
    families: currentCounts.families - deletedFamilyIdsByPhases.size,
    familyEntitlements: currentCounts.familyEntitlements - deletedEntitlementIds.size,
    subscriptionStates: currentCounts.subscriptionStates - deletedSubDocIds.size,
    familyInvites: currentCounts.familyInvites - deletedInviteCodes.size,
    inviteRateLimits: currentCounts.inviteRateLimits - deletedRateLimitDocIds.size,
    accountDeletionJobs: expectedRemainingUsersAfterDeletionJobs,
    revenueCatWebhookEvents: currentCounts.revenueCatWebhookEvents - phaseBTestWebhookEvents.length,
    storageFiles: currentCounts.storageFiles - deletedStoragePaths.size,
  };

  return {
    projectId: EXPECTED_PROJECT_ID,
    auditedAtIso: new Date(nowMs).toISOString(),
    dryRun: !options.apply,
    requestedOptions: options,
    currentCounts,
    expectedRemainingCounts,
    protectedAccounts: protectedAccountDetails,
    protectedFamilies: protectedFamilyDetails,
    skippedRecords,
    phases: {
      phaseA: {
        safeAnonymousCount: phaseASafeAccounts.length,
        safeAnonymousAccounts: phaseASafeAccounts,
        anonymousOnlyFamiliesToDeleteCount: phaseAAnonymousOnlyFamilies.length,
        anonymousOnlyFamiliesToDelete: phaseAAnonymousOnlyFamilies,
        flaggedSharedAnonymousCount: phaseAFlaggedSharedAccounts.length,
        flaggedSharedAnonymousAccounts: phaseAFlaggedSharedAccounts,
        approvedSharedAnonymousUids: phaseASharedApprovedTargets,
      },
      phaseB: {
        standaloneOrphanedUsersCount: phaseBStandaloneOrphanedUsers.length,
        standaloneOrphanedUsers: phaseBStandaloneOrphanedUsers,
        emptyFamiliesCount: phaseBEmptyFamilies.length,
        emptyFamilies: phaseBEmptyFamilies,
        orphanedSubscriptionsCount: phaseBOrphanedSubscriptions.length,
        orphanedSubscriptions: phaseBOrphanedSubscriptions,
        orphanedEntitlementsCount: phaseBOrphanedEntitlements.length,
        orphanedEntitlements: phaseBOrphanedEntitlements,
        orphanedRateLimitsCount: phaseBOrphanedRateLimits.length,
        orphanedRateLimits: phaseBOrphanedRateLimits,
        invalidOrphanedInvitesCount: phaseBInvalidOrphanedInvites.length,
        invalidOrphanedInvites: phaseBInvalidOrphanedInvites,
        testWebhookEventsCount: phaseBTestWebhookEvents.length,
        testWebhookEvents: phaseBTestWebhookEvents,
        orphanedStorageFilesCount: phaseBOrphanedStorageFiles.length,
        orphanedStorageFiles: phaseBOrphanedStorageFiles,
      },
      phaseC: {
        sharedFamilyRepairsCount: phaseCFamilyRepairs.length,
        sharedFamilyRepairs: phaseCFamilyRepairs,
      },
      phaseD: {
        approvedRegisteredTargetsCount: phaseDApprovedTargets.length,
        approvedRegisteredTargets: phaseDApprovedTargets,
      },
    },
  };
}

async function revalidateAndDeleteAccount({
  db,
  auth,
  bucket,
  uid,
  requireStrictAnonymous,
  sandboxAllowedUids,
  nowFn,
}) {
  const userRecord = await auth.getUser(uid);
  const providers = Array.isArray(userRecord.providerData)
    ? userRecord.providerData.map((p) => p && p.providerId).filter(Boolean)
    : [];
  const isStrictAnon = providers.length === 0;
  if (requireStrictAnonymous && !isStrictAnon) {
    return { status: 'skipped', reason: 'account_no_longer_anonymous' };
  }
  if (!requireStrictAnonymous && isStrictAnon) {
    return { status: 'skipped', reason: 'account_is_anonymous' };
  }

  const nowMs = nowFn();
  const [prodSnap, sandboxSnap, userSnap] = await Promise.all([
    db.collection('subscriptionStates').doc(`production_${uid}`).get(),
    db.collection('subscriptionStates').doc(`sandbox_${uid}`).get(),
    db.collection('users').doc(uid).get(),
  ]);
  if (
    (prodSnap.exists && isSubscriptionActive(prodSnap.data(), nowMs)) ||
    (sandboxSnap.exists && isSubscriptionActive(sandboxSnap.data(), nowMs))
  ) {
    return { status: 'skipped', reason: 'active_subscription_protected' };
  }

  if (userSnap.exists) {
    const fid = normalizeString((userSnap.data() || {}).familyId);
    if (fid) {
      const famSnap = await db.collection('families').doc(fid).get();
      if (famSnap.exists && isProtectedFamilyData(famSnap.data())) {
        return { status: 'skipped', reason: 'protected_family_member' };
      }
    }
  }

  const res = await executeAccountDeletion({
    db,
    auth,
    bucket,
    uid,
    nowFn,
    recomputeEntitlement: (targetDb, familyId, opts) =>
      recomputeFamilyEntitlement(targetDb, familyId, {
        ...opts,
        sandboxAllowedUids,
      }),
  });
  return { status: res.status, deletedFamilyIds: res.deletedFamilyIds, updatedFamilyIds: res.updatedFamilyIds };
}

async function executeCleanup({
  db,
  auth,
  bucket,
  projectId,
  options,
  nowFn = () => Date.now(),
}) {
  const analysis = await analyzeCleanupTargets({ db, auth, bucket, options, nowFn });

  if (!options.apply) {
    return { ...analysis, executed: false };
  }

  if (projectId !== EXPECTED_PROJECT_ID || options.confirmProject !== EXPECTED_PROJECT_ID) {
    throw new Error(
      `Refusing destructive cleanup: both runtime project and --confirm-project must equal "${EXPECTED_PROJECT_ID}".`
    );
  }

  const hasExplicitSelection =
    options.phaseA ||
    options.phaseASharedUids.length > 0 ||
    options.phaseB ||
    options.phaseC ||
    options.phaseDUids.length > 0;
  if (!hasExplicitSelection) {
    throw new Error(
      'Refusing --apply without at least one explicit phase/UID flag (--phase-a, --phase-a-shared-uids, --phase-b, --phase-c, --phase-d-uids).'
    );
  }

  if (!options.backupFile) {
    throw new Error('A --backup-file=<path> is required when running with --apply.');
  }

  // Write & verify JSON backup before mutating any record.
  const backupPayload = {
    projectId: EXPECTED_PROJECT_ID,
    backedUpAtIso: new Date(nowFn()).toISOString(),
    phasesPlanned: analysis.phases,
    protectedAccounts: analysis.protectedAccounts,
    protectedFamilies: analysis.protectedFamilies,
  };
  const resolvedBackup = path.resolve(options.backupFile);
  fs.mkdirSync(path.dirname(resolvedBackup), { recursive: true });
  fs.writeFileSync(resolvedBackup, JSON.stringify(backupPayload, null, 2), {
    encoding: 'utf8',
    mode: 0o600,
  });
  const stat = fs.statSync(resolvedBackup);
  if (!stat.isFile() || stat.size === 0) {
    throw new Error('Backup verification failed: backup file missing or empty.');
  }

  const sandboxAllowedUids = parseAllowedUidSet(process.env.SANDBOX_TEST_UIDS || '');
  const executionLog = {
    phaseCRepairedFamilies: [],
    phaseADeletedAccounts: [],
    phaseASkipped: [],
    phaseDDeletedAccounts: [],
    phaseDSkipped: [],
    phaseBDeletedRecords: {
      standaloneOrphanedUsers: 0,
      emptyFamilies: 0,
      orphanedSubscriptions: 0,
      orphanedEntitlements: 0,
      orphanedRateLimits: 0,
      invalidOrphanedInvites: 0,
      testWebhookEvents: 0,
      orphanedStorageFiles: 0,
    },
  };

  // 1. Run Phase C FIRST so dead missing-Auth UIDs are removed from families before account deletions.
  if (options.phaseC) {
    for (const repair of analysis.phases.phaseC.sharedFamilyRepairs) {
      const famRef = db.collection('families').doc(repair.familyId);
      await db.runTransaction(async (tx) => {
        const famSnap = await tx.get(famRef);
        if (!famSnap.exists) return;
        const fData = famSnap.data() || {};
        const nextOwnerRef = db.collection('users').doc(repair.nextOwnerId);
        const nextOwnerSnap = await tx.get(nextOwnerRef);
        const legacyInviteCode = normalizeString(fData.inviteCode).toUpperCase();
        const legacyInviteRef = legacyInviteCode
          ? db.collection('familyInvites').doc(legacyInviteCode)
          : null;
        const legacyInviteSnap = legacyInviteRef ? await tx.get(legacyInviteRef) : null;

        tx.set(famRef, {
          ...fData,
          memberUids: repair.remainingValidMembers,
          memberIds: repair.remainingValidMembers,
          ownerId: repair.nextOwnerId,
          createdBy: repair.nextOwnerId,
          updatedAtMs: nowFn(),
        });

        if (nextOwnerSnap && nextOwnerSnap.exists) {
          tx.set(nextOwnerRef, {
            ...(nextOwnerSnap.data() || {}),
            role: 'owner',
            updatedAtMs: nowFn(),
          });
        }

        if (legacyInviteRef && legacyInviteSnap && legacyInviteSnap.exists) {
          const invData = legacyInviteSnap.data() || {};
          if (!invData.status && invData.ownerId && !repair.remainingValidMembers.includes(invData.ownerId)) {
            tx.set(legacyInviteRef, { ...invData, ownerId: repair.nextOwnerId });
          }
        }
      });

      for (const badUid of repair.removeInvalidMembers) {
        try {
          await auth.getUser(badUid);
        } catch (err) {
          if (err && err.code === 'auth/user-not-found') {
            await db.recursiveDelete(db.collection('users').doc(badUid));
          }
        }
      }

      await recomputeFamilyEntitlement(db, repair.familyId, {
        nowFn,
        sandboxAllowedUids,
      });
      executionLog.phaseCRepairedFamilies.push(repair.familyId);
    }
  }

  // 2. Phase A: Strictly anonymous accounts + explicitly approved shared-family anonymous UIDs
  const phaseAUidsToRun = [];
  if (options.phaseA) {
    for (const acc of analysis.phases.phaseA.safeAnonymousAccounts) {
      phaseAUidsToRun.push(acc.uid);
    }
  }
  for (const sharedUid of analysis.phases.phaseA.approvedSharedAnonymousUids) {
    if (!phaseAUidsToRun.includes(sharedUid)) phaseAUidsToRun.push(sharedUid);
  }

  for (const uid of phaseAUidsToRun) {
    const res = await revalidateAndDeleteAccount({
      db,
      auth,
      bucket,
      uid,
      requireStrictAnonymous: true,
      sandboxAllowedUids,
      nowFn,
    });
    if (res.status === 'skipped') {
      executionLog.phaseASkipped.push({ uid, reason: res.reason });
    } else {
      executionLog.phaseADeletedAccounts.push({ uid, ...res });
    }
  }

  // 3. Phase D: Explicitly approved registered test UIDs
  for (const target of analysis.phases.phaseD.approvedRegisteredTargets) {
    const res = await revalidateAndDeleteAccount({
      db,
      auth,
      bucket,
      uid: target.uid,
      requireStrictAnonymous: false,
      sandboxAllowedUids,
      nowFn,
    });
    if (res.status === 'skipped') {
      executionLog.phaseDSkipped.push({ uid: target.uid, reason: res.reason });
    } else {
      executionLog.phaseDDeletedAccounts.push({ uid: target.uid, ...res });
    }
  }

  // 4. Phase B: Orphaned technical records (never touching accountDeletionJobs tombstones or non-TEST webhooks)
  if (options.phaseB) {
    for (const u of analysis.phases.phaseB.standaloneOrphanedUsers) {
      try {
        await auth.getUser(u.uid);
      } catch (err) {
        if (err && err.code === 'auth/user-not-found') {
          await db.recursiveDelete(db.collection('users').doc(u.uid));
          executionLog.phaseBDeletedRecords.standaloneOrphanedUsers++;
        }
      }
    }

    for (const fam of analysis.phases.phaseB.emptyFamilies) {
      await bucket.deleteFiles({ prefix: `families/${fam.familyId}/` });
      await db.recursiveDelete(db.collection('families').doc(fam.familyId));
      executionLog.phaseBDeletedRecords.emptyFamilies++;
    }

    for (const sub of analysis.phases.phaseB.orphanedSubscriptions) {
      await db.collection('subscriptionStates').doc(sub.docId).delete();
      executionLog.phaseBDeletedRecords.orphanedSubscriptions++;
    }

    for (const ent of analysis.phases.phaseB.orphanedEntitlements) {
      await db.collection('familyEntitlements').doc(ent.familyId).delete();
      executionLog.phaseBDeletedRecords.orphanedEntitlements++;
    }

    for (const rl of analysis.phases.phaseB.orphanedRateLimits) {
      await db.collection('inviteRateLimits').doc(rl.docId).delete();
      executionLog.phaseBDeletedRecords.orphanedRateLimits++;
    }

    for (const inv of analysis.phases.phaseB.invalidOrphanedInvites) {
      await db.collection('familyInvites').doc(inv.code).delete();
      executionLog.phaseBDeletedRecords.invalidOrphanedInvites++;
    }

    for (const evt of analysis.phases.phaseB.testWebhookEvents) {
      await db.collection('revenueCatWebhookEvents').doc(evt.eventId).delete();
      executionLog.phaseBDeletedRecords.testWebhookEvents++;
    }

    for (const f of analysis.phases.phaseB.orphanedStorageFiles) {
      if (typeof bucket.file === 'function') {
        await bucket.file(f.path).delete({ ignoreNotFound: true });
      } else {
        await bucket.deleteFiles({ prefix: f.path });
      }
      executionLog.phaseBDeletedRecords.orphanedStorageFiles++;
    }
  }

  return {
    ...analysis,
    executed: true,
    backupWritten: resolvedBackup,
    executionLog,
  };
}

if (require.main === module) {
  const options = parseArgs(process.argv.slice(2));
  const projectId =
    normalizeString(process.env.GOOGLE_CLOUD_PROJECT) ||
    normalizeString(process.env.GCLOUD_PROJECT) ||
    EXPECTED_PROJECT_ID;

  initializeApp({
    projectId,
    storageBucket: STORAGE_BUCKET_CANDIDATES[0],
  });

  const db = getFirestore();
  const auth = getAuth();
  const storage = getStorage();

  resolveStorageBucket(storage)
    .then((bucket) => executeCleanup({ db, auth, bucket, projectId, options }))
    .then((report) => {
      console.log(JSON.stringify(report, null, 2));
    })
    .catch((err) => {
      console.error('Cleanup failed:', (err && err.message) || err);
      process.exitCode = 1;
    });
}

module.exports = {
  EXPECTED_PROJECT_ID,
  PROTECTED_FAMILY_NAMES,
  parseArgs,
  analyzeCleanupTargets,
  executeCleanup,
};
