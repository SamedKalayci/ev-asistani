'use strict';

/**
 * Dry-run-capable release-readiness migration script.
 *
 * Default mode: DRY RUN (reads only, zero writes).
 * Apply mode: pass `--apply` (and optionally `--normalize-storage-paths` after new app rollout).
 */

const fs = require('node:fs');
const path = require('node:path');
const { initializeApp } = require('firebase-admin/app');
const { FieldValue, getFirestore } = require('firebase-admin/firestore');
const { recomputeFamilyEntitlement } = require('../src/family_entitlement_sync');

function extractStoragePathFromUrl(value) {
  if (typeof value !== 'string') return null;
  const trimmed = value.trim();
  if (!trimmed) return null;
  if (trimmed.startsWith('families/') || trimmed.startsWith('users/')) {
    return null; // Already normalized canonical object path.
  }
  try {
    const uri = new URL(trimmed);
    if (uri.hostname !== 'firebasestorage.googleapis.com') return null;
    const marker = '/o/';
    const idx = uri.pathname.indexOf(marker);
    if (idx === -1) return null;
    const objectPath = decodeURIComponent(uri.pathname.slice(idx + marker.length));
    if (objectPath.startsWith('families/') || objectPath.startsWith('users/')) {
      return objectPath;
    }
  } catch (_) {}
  return null;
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

function doesEntitlementNeedUpdate(familyData, existingEnt, subscriptionStatesById, nowMs) {
  const memberUids = normalizeMemberUids(familyData.memberUids);
  const activeSubscriberUids = [];
  let hasLifetime = false;
  let maxExpiresAtMs = null;

  for (const uid of memberUids) {
    const subData = subscriptionStatesById.get(`production_${uid}`);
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

  if (!existingEnt) return true;
  return !(
    existingEnt.isAdFree === isAdFree &&
    existingEnt.verifiedAdFree === verifiedAdFree &&
    existingEnt.legacyCompatibilityAdFree === legacyCompatibilityAdFree &&
    existingEnt.maxExpiresAtMs === computedExpiresAtMs &&
    existingEnt.memberCount === memberCount &&
    arraysEqual(normalizeMemberUids(existingEnt.activeSubscriberUids), activeSubscriberUids)
  );
}

async function runMigration({
  db,
  apply = false,
  normalizeStoragePaths = false,
  revokeLegacyInvites = false,
  projectId = null,
  nowFn = () => Date.now(),
}) {
  const nowMs = nowFn();
  const [familiesSnap, usersSnap, invitesSnap, subsSnap, entitlementsSnap] = await Promise.all([
    db.collection('families').get(),
    db.collection('users').get(),
    db.collection('familyInvites').get(),
    db.collection('subscriptionStates').get(),
    db.collection('familyEntitlements').get(),
  ]);

  const subscriptionStatesById = new Map();
  let activeProductionSubscriptions = 0;
  for (const doc of subsSnap.docs) {
    const data = doc.data() || {};
    subscriptionStatesById.set(doc.id, data);
    if (doc.id.startsWith('production_') && isVerifiedProductionActive(data, nowMs)) {
      activeProductionSubscriptions++;
    }
  }

  const existingEntitlementsByFamilyId = new Map();
  for (const doc of entitlementsSnap.docs) {
    existingEntitlementsByFamilyId.set(doc.id, doc.data() || {});
  }

  const summary = {
    apply,
    normalizeStoragePaths,
    revokeLegacyInvites,
    projectId,
    usersScanned: usersSnap.size,
    familiesScanned: familiesSnap.size,
    invitesExisting: invitesSnap.size,
    legacyPermanentInvitesDetected: 0,
    legacyPermanentInvitesRevoked: 0,
    subscriptionStatesScanned: subsSnap.size,
    activeProductionSubscriptions,
    familiesOwnerBackfilled: 0,
    familiesMissingOwner: 0,
    familiesLegacyFlagged: 0,
    unverifiedLegacyFamilyFlags: 0,
    unverifiedLegacyFamilyIds: [],
    unverifiedLegacyUserFlags: 0,
    unverifiedLegacyUserIds: [],
    legacyShortInviteCodes: 0,
    entitlementsRecomputed: 0,
    storageUrlsDetected: 0,
    familyStorageUrlsDetected: 0,
    userStorageUrlsDetected: 0,
    storageUrlsNormalized: 0,
  };

  for (const inviteDoc of invitesSnap.docs) {
    const invData = inviteDoc.data() || {};
    const hasNumericExpiry = Number.isFinite(Number(invData.expiresAtMs));
    const isAlreadyInactive = invData.status === 'used' || invData.status === 'revoked';
    if (!hasNumericExpiry && !isAlreadyInactive) {
      summary.legacyPermanentInvitesDetected++;
      if (apply && revokeLegacyInvites) {
        await inviteDoc.ref.update({
          status: 'revoked',
          revokedAtMs: nowMs,
          revokedReason: 'legacy_permanent_invite_retired',
          updatedAtMs: nowMs,
        });
        summary.legacyPermanentInvitesRevoked++;
      }
    }
  }

  for (const famDoc of familiesSnap.docs) {
    const data = famDoc.data() || {};
    const updates = {};

    const ownerId =
      (typeof data.ownerId === 'string' && data.ownerId.trim()) ||
      (typeof data.createdBy === 'string' && data.createdBy.trim()) ||
      '';
    if (!data.ownerId && ownerId) {
      updates.ownerId = ownerId;
      summary.familiesOwnerBackfilled++;
    } else if (!ownerId) {
      summary.familiesMissingOwner++;
    }

    const hadLegacyPaid = data.isAdFree === true || data.isPremium === true;
    const memberUids = normalizeMemberUids(data.memberUids);
    const hasVerifiedMemberSub = memberUids.some((uid) =>
      isVerifiedProductionActive(subscriptionStatesById.get(`production_${uid}`), nowMs)
    );
    if ((hadLegacyPaid || data.legacyAdFree === true) && !hasVerifiedMemberSub) {
      summary.unverifiedLegacyFamilyFlags++;
      if (summary.unverifiedLegacyFamilyIds.length < 50) {
        summary.unverifiedLegacyFamilyIds.push(famDoc.id);
      }
    }
    if (hadLegacyPaid && data.legacyAdFree !== true) {
      updates.legacyAdFree = true;
      summary.familiesLegacyFlagged++;
    }

    if (apply && Object.keys(updates).length > 0) {
      await famDoc.ref.update(updates);
    }

    const inviteCode =
      typeof data.inviteCode === 'string' ? data.inviteCode.trim().toUpperCase() : '';
    if (inviteCode && inviteCode.length < 10) {
      summary.legacyShortInviteCodes++;
    }

    if (apply) {
      const res = await recomputeFamilyEntitlement(db, famDoc.id, { nowFn });
      if (res.changed) summary.entitlementsRecomputed++;
    } else {
      const effectiveFamilyData =
        Object.keys(updates).length > 0 ? { ...data, ...updates } : data;
      const existingEnt = existingEntitlementsByFamilyId.get(famDoc.id) || null;
      if (doesEntitlementNeedUpdate(effectiveFamilyData, existingEnt, subscriptionStatesById, nowMs)) {
        summary.entitlementsRecomputed++;
      }
    }

    const mediaSubcollections = [
      ['warrantyItems', 'invoiceUrl'],
      ['expiryItems', 'imageUrl'],
      ['vaultItems', 'fileUrl'],
    ];
    for (const [subName, field] of mediaSubcollections) {
      const subSnap = await famDoc.ref.collection(subName).get();
      for (const itemDoc of subSnap.docs) {
        const canonical = extractStoragePathFromUrl((itemDoc.data() || {})[field]);
        if (!canonical) continue;
        summary.storageUrlsDetected++;
        summary.familyStorageUrlsDetected++;
        if (apply && normalizeStoragePaths) {
          await itemDoc.ref.update({ [field]: canonical });
          summary.storageUrlsNormalized++;
        }
      }
    }
  }

  for (const userDoc of usersSnap.docs) {
    const userData = userDoc.data() || {};
    const hadUnverifiedUserBillingFlag =
      userData.isAdFree === true ||
      userData.isPremium === true ||
      userData.legacyAdFree === true;
    if (
      hadUnverifiedUserBillingFlag &&
      !isVerifiedProductionActive(subscriptionStatesById.get(`production_${userDoc.id}`), nowMs)
    ) {
      summary.unverifiedLegacyUserFlags++;
      if (summary.unverifiedLegacyUserIds.length < 50) {
        summary.unverifiedLegacyUserIds.push(userDoc.id);
      }
    }

    const updates = {};
    for (const field of ['photoUrl', 'avatarUrl']) {
      const canonical = extractStoragePathFromUrl(userData[field]);
      if (!canonical) continue;
      summary.storageUrlsDetected++;
      summary.userStorageUrlsDetected++;
      if (apply && normalizeStoragePaths) {
        updates[field] = canonical;
        summary.storageUrlsNormalized++;
      }
    }
    if (apply && normalizeStoragePaths && Object.keys(updates).length > 0) {
      await userDoc.ref.update(updates);
    }
  }

  return summary;
}

async function runInvitesOnlyMigration({
  db,
  apply = false,
  projectId = null,
  backupFile = null,
}) {
  const [familiesSnap, invitesSnap] = await Promise.all([
    db.collection('families').get(),
    db.collection('familyInvites').get(),
  ]);

  const existingInvitesMap = new Map();
  const existingInvitesBackup = [];
  for (const doc of invitesSnap.docs) {
    const data = doc.data() || {};
    existingInvitesMap.set(doc.id, data);
    existingInvitesBackup.push({ id: doc.id, data });
  }

  const seenFamilyInvites = new Map();
  const conflicts = [];
  const plannedInvites = [];
  const affectedFamiliesBackup = [];

  for (const famDoc of familiesSnap.docs) {
    const data = famDoc.data() || {};
    const inviteCode =
      typeof data.inviteCode === 'string' ? data.inviteCode.trim().toUpperCase() : '';
    if (!inviteCode) continue;

    const ownerId =
      (typeof data.ownerId === 'string' && data.ownerId.trim()) ||
      (typeof data.createdBy === 'string' && data.createdBy.trim()) ||
      '';

    if (seenFamilyInvites.has(inviteCode)) {
      conflicts.push({
        inviteCode,
        familyId: famDoc.id,
        conflictingFamilyId: seenFamilyInvites.get(inviteCode),
        reason: 'duplicate_family_invite_code',
      });
      continue;
    }
    seenFamilyInvites.set(inviteCode, famDoc.id);

    if (existingInvitesMap.has(inviteCode)) {
      const existingData = existingInvitesMap.get(inviteCode) || {};
      const mappedFamilyId =
        typeof existingData.familyId === 'string' ? existingData.familyId.trim() : '';
      if (mappedFamilyId !== famDoc.id) {
        conflicts.push({
          inviteCode,
          familyId: famDoc.id,
          conflictingFamilyId: mappedFamilyId || null,
          reason: 'existing_invite_doc_mismatch',
        });
      }
      continue;
    }

    if (!ownerId) {
      conflicts.push({
        inviteCode,
        familyId: famDoc.id,
        conflictingFamilyId: null,
        reason: 'missing_owner',
      });
      continue;
    }

    plannedInvites.push({ inviteCode, familyId: famDoc.id, ownerId });
    affectedFamiliesBackup.push({
      familyId: famDoc.id,
      inviteCode,
      ownerId,
      createdBy: data.createdBy || null,
      memberUids: Array.isArray(data.memberUids) ? data.memberUids : [],
    });
  }

  const invitesBefore = invitesSnap.size;

  if (conflicts.length > 0) {
    return {
      invitesOnly: true,
      apply,
      projectId,
      aborted: true,
      conflictCount: conflicts.length,
      conflicts,
      invitesBefore,
      invitesPlanned: plannedInvites.length,
      invitesCreated: 0,
      invitesFailed: 0,
      invitesAfter: invitesBefore,
      invitesVerified: 0,
      backupWritten: false,
      failures: [],
    };
  }

  let backupWritten = false;
  let invitesCreated = 0;
  const failures = [];

  if (apply) {
    if (!backupFile || typeof backupFile !== 'string' || !backupFile.trim()) {
      throw new Error('A --backup-file=<path> is required when running --invites-only --apply.');
    }

    const resolvedBackupPath = path.resolve(backupFile.trim());
    fs.mkdirSync(path.dirname(resolvedBackupPath), { recursive: true });
    fs.writeFileSync(
      resolvedBackupPath,
      JSON.stringify(
        {
          projectId,
          backedUpAtIso: new Date().toISOString(),
          existingInvites: existingInvitesBackup,
          affectedFamilies: affectedFamiliesBackup,
          plannedInvites,
        },
        null,
        2
      ),
      { encoding: 'utf8', mode: 0o600 }
    );
    const stat = fs.statSync(resolvedBackupPath);
    if (!stat.isFile() || stat.size === 0) {
      throw new Error('Backup verification failed: backup file is missing or empty.');
    }
    backupWritten = true;

    for (const item of plannedInvites) {
      try {
        await db.collection('familyInvites').doc(item.inviteCode).create({
          familyId: item.familyId,
          ownerId: item.ownerId,
          createdAt: FieldValue.serverTimestamp(),
        });
        invitesCreated++;
      } catch (err) {
        failures.push({
          inviteCode: item.inviteCode,
          familyId: item.familyId,
          error: String((err && err.message) || err),
        });
      }
    }

    const postInvitesSnap = await db.collection('familyInvites').get();
    const postMap = new Map();
    for (const doc of postInvitesSnap.docs) {
      postMap.set(doc.id, doc.data() || {});
    }

    let invitesVerified = 0;
    for (const item of plannedInvites) {
      const live = postMap.get(item.inviteCode);
      if (live && live.familyId === item.familyId && live.ownerId === item.ownerId) {
        invitesVerified++;
      }
    }

    return {
      invitesOnly: true,
      apply,
      projectId,
      aborted: false,
      conflictCount: 0,
      conflicts: [],
      invitesBefore,
      invitesPlanned: plannedInvites.length,
      invitesCreated,
      invitesFailed: failures.length,
      invitesAfter: postInvitesSnap.size,
      invitesVerified,
      backupWritten,
      failures,
    };
  }

  return {
    invitesOnly: true,
    apply,
    projectId,
    aborted: false,
    conflictCount: 0,
    conflicts: [],
    invitesBefore,
    invitesPlanned: plannedInvites.length,
    invitesCreated: 0,
    invitesFailed: 0,
    invitesAfter: invitesBefore,
    invitesVerified: 0,
    backupWritten: false,
    failures: [],
  };
}

if (require.main === module) {
  const rawArgs = process.argv.slice(2);
  const args = new Set(rawArgs);
  const apply = args.has('--apply');
  const invitesOnly = args.has('--invites-only');
  const normalizeStoragePaths = args.has('--normalize-storage-paths');
  const revokeLegacyInvites = args.has('--revoke-legacy-invites');
  const backupArg = rawArgs.find((a) => a.startsWith('--backup-file='));
  const backupFile = backupArg ? backupArg.slice('--backup-file='.length) : null;
  const projectId =
    process.env.GOOGLE_CLOUD_PROJECT || process.env.GCLOUD_PROJECT || undefined;

  if (invitesOnly && normalizeStoragePaths) {
    console.error('Cannot combine --invites-only with --normalize-storage-paths.');
    process.exit(1);
  }

  initializeApp(projectId ? { projectId } : undefined);
  const db = getFirestore();

  const runner = invitesOnly
    ? runInvitesOnlyMigration({
        db,
        apply,
        projectId: projectId || null,
        backupFile,
      })
    : runMigration({
        db,
        apply,
        normalizeStoragePaths,
        revokeLegacyInvites,
        projectId: projectId || null,
      });

  runner
    .then((summary) => {
      console.log(JSON.stringify(summary, null, 2));
      if (
        summary.aborted ||
        summary.invitesFailed > 0 ||
        (invitesOnly && apply && summary.invitesVerified !== summary.invitesPlanned)
      ) {
        process.exitCode = 1;
      }
    })
    .catch((err) => {
      console.error('Migration failed:', err);
      process.exitCode = 1;
    });
}

module.exports = {
  extractStoragePathFromUrl,
  runMigration,
  runInvitesOnlyMigration,
};
