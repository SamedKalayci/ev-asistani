'use strict';

const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const test = require('node:test');
const assert = require('node:assert/strict');

const {
  EXPECTED_PROJECT_ID,
  parseArgs,
  analyzeCleanupTargets,
  executeCleanup,
} = require('../scripts/cleanup_orphaned_and_test_data');

function createMockFirebaseEnv({ authUsers = [], docs = {}, files = [] }) {
  const store = new Map();
  for (const [docPath, data] of Object.entries(docs)) {
    store.set(docPath, structuredClone(data));
  }
  const authMap = new Map(authUsers.map((u) => [u.uid, structuredClone(u)]));
  const storageSet = new Set(files);
  let lock = Promise.resolve();

  function makeRef(docPath) {
    return {
      path: docPath,
      id: docPath.split('/').pop(),
      async get() {
        const d = store.get(docPath);
        return { exists: d !== undefined, id: docPath.split('/').pop(), data: () => (d ? structuredClone(d) : undefined) };
      },
      async set(data) {
        store.set(docPath, structuredClone(data));
      },
      async delete() {
        store.delete(docPath);
      },
      async listCollections() {
        const prefix = `${docPath}/`;
        const subNames = new Set();
        for (const key of store.keys()) {
          if (key.startsWith(prefix)) {
            const rest = key.slice(prefix.length);
            const seg = rest.split('/')[0];
            if (seg) subNames.add(seg);
          }
        }
        return Array.from(subNames).map((subName) => ({
          id: subName,
          async get() {
            const subPrefix = `${docPath}/${subName}/`;
            const matched = [];
            for (const [k, v] of store.entries()) {
              if (k.startsWith(subPrefix) && k.slice(subPrefix.length).indexOf('/') === -1) {
                matched.push({ id: k.slice(subPrefix.length), data: () => structuredClone(v) });
              }
            }
            return { docs: matched };
          },
        }));
      },
    };
  }

  const db = {
    store,
    collection(name) {
      return {
        doc(id) {
          return makeRef(`${name}/${id}`);
        },
        async get() {
          const matched = [];
          for (const [k, v] of store.entries()) {
            if (k.startsWith(`${name}/`) && k.slice(name.length + 1).indexOf('/') === -1) {
              const id = k.slice(name.length + 1);
              matched.push({ id, ref: makeRef(k), data: () => structuredClone(v) });
            }
          }
          return { docs: matched };
        },
        where(field, op, value) {
          return {
            async get() {
              const matched = [];
              for (const [k, v] of store.entries()) {
                if (k.startsWith(`${name}/`) && k.slice(name.length + 1).indexOf('/') === -1) {
                  const id = k.slice(name.length + 1);
                  if (op === 'array-contains' && Array.isArray(v[field]) && v[field].includes(value)) {
                    matched.push({ id, ref: makeRef(k), data: () => structuredClone(v) });
                  } else if (op === '==' && v[field] === value) {
                    matched.push({ id, ref: makeRef(k), data: () => structuredClone(v) });
                  }
                }
              }
              return { docs: matched };
            },
          };
        },
      };
    },
    async recursiveDelete(ref) {
      const prefix = `${ref.path}/`;
      for (const k of Array.from(store.keys())) {
        if (k === ref.path || k.startsWith(prefix)) store.delete(k);
      }
    },
    async runTransaction(fn) {
      const run = lock.then(async () => {
        const ops = [];
        const tx = {
          async get(ref) {
            const d = store.get(ref.path);
            return { exists: d !== undefined, id: ref.id, data: () => (d ? structuredClone(d) : undefined) };
          },
          set(ref, data) {
            ops.push({ type: 'set', path: ref.path, data: structuredClone(data) });
          },
          delete(ref) {
            ops.push({ type: 'delete', path: ref.path });
          },
        };
        const result = await fn(tx);
        for (const op of ops) {
          if (op.type === 'set') store.set(op.path, op.data);
          else store.delete(op.path);
        }
        return result;
      });
      lock = run.catch(() => {});
      return run;
    },
  };

  const auth = {
    async listUsers() {
      return { users: Array.from(authMap.values()), pageToken: undefined };
    },
    async getUser(uid) {
      if (!authMap.has(uid)) {
        const err = new Error('not found');
        err.code = 'auth/user-not-found';
        throw err;
      }
      return structuredClone(authMap.get(uid));
    },
    async deleteUser(uid) {
      if (!authMap.has(uid)) {
        const err = new Error('not found');
        err.code = 'auth/user-not-found';
        throw err;
      }
      authMap.delete(uid);
    },
  };

  const bucket = {
    async getFiles() {
      return [Array.from(storageSet).map((name) => ({ name, metadata: { size: 100 } }))];
    },
    file(filePath) {
      return {
        async delete() {
          storageSet.delete(filePath);
        },
      };
    },
    async deleteFiles({ prefix }) {
      for (const f of Array.from(storageSet)) {
        if (f.startsWith(prefix)) storageSet.delete(f);
      }
    },
  };

  return { db, auth, bucket, authMap, storageSet };
}

const NOW = Date.parse('2026-12-08T12:00:00Z');
const FUTURE = Date.parse('2099-01-01T00:00:00Z');

test('cleanup script defaults to read-only dry-run, excludes protected accounts/families, and categorizes all phases', async () => {
  const env = createMockFirebaseEnv({
    authUsers: [
      { uid: 'anonSolo', providerData: [], metadata: {} },
      { uid: 'anonNoDoc', providerData: [], metadata: {} },
      { uid: 'anonInProtected', providerData: [], metadata: {} },
      { uid: 'regCanim', email: 'owner@canim.test', providerData: [{ providerId: 'google.com' }], metadata: {} },
      { uid: 'proTester', email: 'tester@test.com', providerData: [{ providerId: 'apple.com' }], metadata: {} },
      { uid: 'regSpare', email: 'spare@test.com', providerData: [{ providerId: 'password' }], metadata: {} },
    ],
    docs: {
      'users/anonSolo': { uid: 'anonSolo', familyId: 'famAnon', role: 'owner' },
      'users/anonInProtected': { uid: 'anonInProtected', familyId: 'famCanim', role: 'member' },
      'users/regCanim': { uid: 'regCanim', familyId: 'famCanim', role: 'owner' },
      'users/proTester': { uid: 'proTester', familyId: 'famProTester', role: 'owner' },
      'users/regSpare': { uid: 'regSpare', familyId: 'famShared', role: 'member' },
      'users/orphanStandalone': { uid: 'orphanStandalone', familyId: null },
      'users/orphanInShared': { uid: 'orphanInShared', familyId: 'famShared', role: 'owner' },
      'families/famAnon': { familyName: 'Anon Ev', ownerId: 'anonSolo', createdBy: 'anonSolo', memberUids: ['anonSolo'], memberIds: ['anonSolo'] },
      'families/famCanim': { familyName: 'Canım Evim', ownerId: 'regCanim', createdBy: 'regCanim', memberUids: ['regCanim', 'anonInProtected'], memberIds: ['regCanim', 'anonInProtected'] },
      'families/famProTester': { familyName: 'Tester Fam', ownerId: 'proTester', createdBy: 'proTester', memberUids: ['proTester'], memberIds: ['proTester'] },
      'families/famShared': { familyName: 'Shared Fam', ownerId: 'orphanInShared', createdBy: 'orphanInShared', memberUids: ['orphanInShared', 'regSpare'], memberIds: ['orphanInShared', 'regSpare'] },
      'families/famShared/vaultItems/v1': { title: 'Keep' },
      'families/famEmpty': { familyName: 'Empty Fam', ownerId: 'gone', createdBy: 'gone', memberUids: [], memberIds: [] },
      'subscriptionStates/sandbox_proTester': { uid: 'proTester', environment: 'SANDBOX', isActive: true, expiresAtMs: FUTURE },
      'subscriptionStates/sandbox_deletedUid': { uid: 'deletedUid', environment: 'SANDBOX', isActive: false },
      'familyEntitlements/famEmpty': { isAdFree: false },
      'familyInvites/INVANON': { familyId: 'famAnon', ownerId: 'anonSolo' },
      'inviteRateLimits/redeem_goneUid': { timestamps: [NOW] },
      'accountDeletionJobs/deletedUid': { uid: 'deletedUid', status: 'completed' },
      'revenueCatWebhookEvents/evtTest': { eventType: 'TEST' },
      'revenueCatWebhookEvents/evtReal': { eventType: 'INITIAL_PURCHASE' },
    },
    files: [
      'families/famAnon/vault/a.pdf',
      'families/famDeleted/vault/orphan.pdf',
      'families/famShared/vault/keep.pdf',
    ],
  });

  // Dry-run with explicit blocked Phase D attempt on protected account
  const options = parseArgs(['--phase-d-uids=proTester']);
  const report = await executeCleanup({
    db: env.db,
    auth: env.auth,
    bucket: env.bucket,
    projectId: EXPECTED_PROJECT_ID,
    options,
    nowFn: () => NOW,
  });

  assert.equal(report.executed, false);
  assert.equal(env.authMap.size, 6);
  assert.equal(env.storageSet.size, 3);
  assert.deepEqual(
    report.phases.phaseA.safeAnonymousAccounts.map((a) => a.uid).sort(),
    ['anonNoDoc', 'anonSolo']
  );
  assert.deepEqual(
    report.phases.phaseA.flaggedSharedAnonymousAccounts.map((a) => a.uid),
    ['anonInProtected']
  );
  assert.equal(report.phases.phaseB.standaloneOrphanedUsersCount, 1);
  assert.equal(report.phases.phaseB.emptyFamiliesCount, 1);
  assert.equal(report.phases.phaseB.orphanedSubscriptionsCount, 1);
  assert.equal(report.phases.phaseB.orphanedEntitlementsCount, 1);
  assert.equal(report.phases.phaseB.orphanedRateLimitsCount, 1);
  assert.equal(report.phases.phaseB.testWebhookEventsCount, 1);
  assert.equal(report.phases.phaseB.orphanedStorageFilesCount, 1);
  assert.equal(report.phases.phaseC.sharedFamilyRepairsCount, 1);
  assert.equal(report.phases.phaseC.sharedFamilyRepairs[0].nextOwnerId, 'regSpare');
  assert.equal(
    report.skippedRecords.some((s) => s.uid === 'proTester' && s.reason === 'active_pro_subscriber_protected'),
    true
  );

  // Applying requires --confirm-project and --backup-file
  await assert.rejects(
    () =>
      executeCleanup({
        db: env.db,
        auth: env.auth,
        bucket: env.bucket,
        projectId: EXPECTED_PROJECT_ID,
        options: parseArgs(['--apply', '--phase-a']),
        nowFn: () => NOW,
      }),
    /confirm-project/
  );

  // Run --apply across phases A + B + C with verified backup
  const backupPath = path.join(os.tmpdir(), `cleanup-backup-test-${Date.now()}.json`);
  try {
    const applied = await executeCleanup({
      db: env.db,
      auth: env.auth,
      bucket: env.bucket,
      projectId: EXPECTED_PROJECT_ID,
      options: parseArgs([
        '--apply',
        '--confirm-project=ev-asistani-1',
        `--backup-file=${backupPath}`,
        '--phase-a',
        '--phase-b',
        '--phase-c',
      ]),
      nowFn: () => NOW,
    });

    assert.equal(applied.executed, true);
    assert.equal(fs.existsSync(backupPath), true);

    // Preserved: protected Canım Evim, active proTester, repaired famShared + shared files, and tombstones
    assert.equal(env.authMap.has('regCanim'), true);
    assert.equal(env.authMap.has('anonInProtected'), true);
    assert.equal(env.authMap.has('proTester'), true);
    assert.equal(env.authMap.has('regSpare'), true);
    assert.equal(env.authMap.has('anonSolo'), false);
    assert.equal(env.authMap.has('anonNoDoc'), false);

    assert.equal(env.db.store.get('families/famShared').ownerId, 'regSpare');
    assert.deepEqual(env.db.store.get('families/famShared').memberUids, ['regSpare']);
    assert.equal(env.db.store.get('users/regSpare').role, 'owner');
    assert.equal(env.db.store.get('families/famShared/vaultItems/v1').title, 'Keep');
    assert.equal(env.storageSet.has('families/famShared/vault/keep.pdf'), true);
    assert.equal(env.storageSet.has('families/famAnon/vault/a.pdf'), false);
    assert.equal(env.storageSet.has('families/famDeleted/vault/orphan.pdf'), false);
    assert.equal(env.db.store.get('accountDeletionJobs/deletedUid').status, 'completed');
    assert.equal(env.db.store.get('revenueCatWebhookEvents/evtReal').eventType, 'INITIAL_PURCHASE');
    assert.equal(env.db.store.get('revenueCatWebhookEvents/evtTest'), undefined);
  } finally {
    if (fs.existsSync(backupPath)) fs.unlinkSync(backupPath);
  }
});
