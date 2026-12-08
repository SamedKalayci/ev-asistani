'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const {
  createDeleteUserAccountHandler,
  executeAccountDeletion,
} = require('../src/account_deletion');
const {
  createGenerateFamilyInviteHandler,
  createRedeemFamilyInviteHandler,
} = require('../src/family_invites');

function createDeletionFakeInfra() {
  const store = new Map();
  const storageFiles = new Set();
  const deletedAuthUsers = [];
  const callOrder = [];
  let lock = Promise.resolve();
  let failOnceOnPersonalStorage = false;

  function makeRef(path) {
    return {
      path,
      id: path.split('/').pop(),
      async get() {
        const data = store.get(path);
        return {
          exists: data !== undefined,
          id: path.split('/').pop(),
          data: () => (data ? structuredClone(data) : undefined),
        };
      },
      async set(data) {
        store.set(path, structuredClone(data));
      },
      async delete() {
        store.delete(path);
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
        where(field, op, value) {
          return {
            async get() {
              const docs = [];
              for (const [path, data] of store.entries()) {
                if (!path.startsWith(`${name}/`) || path.split('/').length !== 2) continue;
                const val = data[field];
                if (op === 'array-contains' && Array.isArray(val) && val.includes(value)) {
                  docs.push({ id: path.split('/').pop(), data: () => structuredClone(data) });
                } else if (op === '==' && val === value) {
                  docs.push({ id: path.split('/').pop(), data: () => structuredClone(data) });
                }
              }
              return { docs };
            },
          };
        },
      };
    },
    async recursiveDelete(ref) {
      callOrder.push(`recursiveDelete:${ref.path}`);
      const prefix = `${ref.path}/`;
      for (const key of Array.from(store.keys())) {
        if (key === ref.path || key.startsWith(prefix)) {
          store.delete(key);
        }
      }
    },
    async runTransaction(fn) {
      const run = lock.then(async () => {
        const ops = [];
        const tx = {
          async get(ref) {
            const data = store.get(ref.path);
            return {
              exists: data !== undefined,
              data: () => (data ? structuredClone(data) : undefined),
            };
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

  const bucket = {
    async deleteFiles({ prefix }) {
      callOrder.push(`deleteFiles:${prefix}`);
      if (failOnceOnPersonalStorage && prefix.startsWith('users/')) {
        failOnceOnPersonalStorage = false;
        throw new Error('transient-storage-error');
      }
      for (const file of Array.from(storageFiles)) {
        if (file.startsWith(prefix)) {
          storageFiles.delete(file);
        }
      }
    },
  };

  const auth = {
    async deleteUser(uid) {
      callOrder.push(`deleteAuth:${uid}`);
      if (deletedAuthUsers.includes(uid)) {
        const err = new Error('not found');
        err.code = 'auth/user-not-found';
        throw err;
      }
      deletedAuthUsers.push(uid);
    },
  };

  return {
    db,
    bucket,
    auth,
    storageFiles,
    deletedAuthUsers,
    callOrder,
    setFailOnceOnPersonalStorage: (val) => {
      failOnceOnPersonalStorage = val;
    },
  };
}

const NOW = Date.parse('2026-12-01T12:00:00Z');
const FRESH_AUTH_TIME = Math.floor(NOW / 1000) - 30;
const STALE_AUTH_TIME = Math.floor(NOW / 1000) - 600;

test('rejects unauthenticated and stale auth_time requests', async () => {
  const { db, bucket, auth } = createDeletionFakeInfra();
  const handler = createDeleteUserAccountHandler({ db, bucket, auth, nowFn: () => NOW });

  await assert.rejects(() => handler({ auth: null }), { code: 'unauthenticated' });
  await assert.rejects(
    () => handler({ auth: { uid: 'u1', token: { auth_time: STALE_AUTH_TIME } } }),
    { code: 'failed-precondition', message: 'requires-recent-login' }
  );
});

test('sole-member deletion cleans nested family data, files, invite, subscription, and deletes auth last', async () => {
  const { db, bucket, auth, storageFiles, deletedAuthUsers, callOrder } = createDeletionFakeInfra();

  db.store.set('users/u1', { uid: 'u1', familyId: 'fam-1' });
  db.store.set('families/fam-1', {
    ownerId: 'u1',
    createdBy: 'u1',
    inviteCode: 'CODE123456',
    memberUids: ['u1'],
    memberIds: ['u1'],
  });
  db.store.set('families/fam-1/vault/doc-1', { title: 'Passport' });
  db.store.set('familyInvites/CODE123456', { familyId: 'fam-1', ownerId: 'u1' });
  db.store.set('familyEntitlements/fam-1', { isAdFree: true });
  db.store.set('subscriptionStates/production_u1', { uid: 'u1', isActive: true });
  storageFiles.add('users/u1/avatar.jpg');
  storageFiles.add('families/fam-1/vault/doc-1.pdf');

  const handler = createDeleteUserAccountHandler({ db, bucket, auth, nowFn: () => NOW });
  const res = await handler({ auth: { uid: 'u1', token: { auth_time: FRESH_AUTH_TIME } } });

  assert.equal(res.status, 'completed');
  assert.deepEqual(res.deletedFamilyIds, ['fam-1']);
  assert.equal(db.store.get('users/u1'), undefined);
  assert.equal(db.store.get('families/fam-1'), undefined);
  assert.equal(db.store.get('families/fam-1/vault/doc-1'), undefined);
  assert.equal(db.store.get('familyInvites/CODE123456'), undefined);
  assert.equal(db.store.get('familyEntitlements/fam-1'), undefined);
  assert.equal(db.store.get('subscriptionStates/production_u1'), undefined);
  assert.equal(storageFiles.size, 0);
  assert.deepEqual(deletedAuthUsers, ['u1']);
  assert.equal(callOrder[callOrder.length - 1], 'deleteAuth:u1');
  assert.equal(db.store.get('accountDeletionJobs/u1').status, 'completed');
});

test('multi-member owner deletion transfers ownership, preserves shared data, and retries safely after failure', async () => {
  const { db, bucket, auth, storageFiles, deletedAuthUsers, setFailOnceOnPersonalStorage } =
    createDeletionFakeInfra();

  db.store.set('users/u1', { uid: 'u1', familyId: 'fam-2' });
  db.store.set('families/fam-2', {
    ownerId: 'u1',
    createdBy: 'u1',
    inviteCode: 'SHAREDCODE',
    memberUids: ['u1', 'u2'],
    memberIds: ['u1', 'u2'],
  });
  db.store.set('families/fam-2/shoppingItems/item-1', { name: 'Milk' });
  db.store.set('familyInvites/SHAREDCODE', { familyId: 'fam-2', ownerId: 'u1' });
  db.store.set('subscriptionStates/production_u1', {
    uid: 'u1',
    environment: 'PRODUCTION',
    isActive: true,
    expiresAtMs: Date.parse('2099-01-01T00:00:00Z'),
  });
  storageFiles.add('users/u1/avatar.jpg');
  storageFiles.add('families/fam-2/vault/shared.pdf');

  setFailOnceOnPersonalStorage(true);
  const handler = createDeleteUserAccountHandler({ db, bucket, auth, nowFn: () => NOW });

  // First attempt fails mid-cleanup -> Auth user NOT deleted, job marked failed
  await assert.rejects(
    () => handler({ auth: { uid: 'u1', token: { auth_time: FRESH_AUTH_TIME } } }),
    { code: 'internal' }
  );
  assert.equal(deletedAuthUsers.length, 0);
  assert.equal(db.store.get('accountDeletionJobs/u1').status, 'failed');

  // Retry completes cleanly and idempotently
  const retryRes = await handler({ auth: { uid: 'u1', token: { auth_time: FRESH_AUTH_TIME } } });
  assert.equal(retryRes.status, 'completed');
  assert.equal(db.store.get('families/fam-2').ownerId, 'u2');
  assert.deepEqual(db.store.get('families/fam-2').memberUids, ['u2']);
  assert.equal(db.store.get('familyInvites/SHAREDCODE').ownerId, 'u2');
  assert.equal(db.store.get('families/fam-2/shoppingItems/item-1').name, 'Milk');
  assert.equal(storageFiles.has('families/fam-2/vault/shared.pdf'), true);
  assert.equal(storageFiles.has('users/u1/avatar.jpg'), false);
  assert.equal(db.store.get('familyEntitlements/fam-2').isAdFree, false);
  assert.deepEqual(deletedAuthUsers, ['u1']);

  // Calling again returns already_completed without touching Auth
  const secondRetry = await handler({ auth: { uid: 'u1', token: { auth_time: FRESH_AUTH_TIME } } });
  assert.equal(secondRetry.status, 'already_completed');
});

test('anonymous user deletion succeeds with stale auth_time, deletes recursive user tree & inviteRateLimits, and cleans all historical familyInvites', async () => {
  const { db, bucket, auth, storageFiles, deletedAuthUsers } = createDeletionFakeInfra();

  db.store.set('users/anon1', { uid: 'anon1', familyId: 'fam-anon' });
  db.store.set('users/anon1/notifications/n1', { title: 'Alert' });
  db.store.set('families/fam-anon', {
    ownerId: 'anon1',
    createdBy: 'anon1',
    inviteCode: 'LEGACYCODE',
    activeInviteCode: 'ACTIVE1234',
    memberUids: ['anon1'],
    memberIds: ['anon1'],
  });
  db.store.set('families/fam-anon/budgets/b1', { limit: 100 });
  db.store.set('familyInvites/LEGACYCODE', { familyId: 'fam-anon', ownerId: 'anon1' });
  db.store.set('familyInvites/ACTIVE1234', { familyId: 'fam-anon', ownerId: 'anon1', status: 'active' });
  db.store.set('familyInvites/OLDREVOKED', { familyId: 'fam-anon', ownerId: 'anon1', status: 'revoked' });
  db.store.set('familyInvites/OLDUSED123', { familyId: 'fam-anon', ownerId: 'anon1', status: 'used' });
  db.store.set('inviteRateLimits/generate_anon1', { timestamps: [NOW - 1000] });
  db.store.set('inviteRateLimits/redeem_anon1', { timestamps: [NOW - 1000] });
  storageFiles.add('users/anon1/profile.png');
  storageFiles.add('families/fam-anon/vault/id.pdf');

  const handler = createDeleteUserAccountHandler({ db, bucket, auth, nowFn: () => NOW });

  // Registered user with stale auth_time MUST still be rejected
  await assert.rejects(
    () =>
      handler({
        auth: {
          uid: 'reg1',
          token: { auth_time: STALE_AUTH_TIME, firebase: { sign_in_provider: 'password' } },
        },
      }),
    { code: 'failed-precondition', message: 'requires-recent-login' }
  );

  // Anonymous user with stale auth_time MUST succeed
  const res = await handler({
    auth: {
      uid: 'anon1',
      token: { auth_time: STALE_AUTH_TIME, firebase: { sign_in_provider: 'anonymous' } },
    },
  });
  assert.equal(res.status, 'completed');
  assert.deepEqual(res.deletedFamilyIds, ['fam-anon']);
  assert.equal(db.store.get('users/anon1'), undefined);
  assert.equal(db.store.get('users/anon1/notifications/n1'), undefined);
  assert.equal(db.store.get('families/fam-anon'), undefined);
  assert.equal(db.store.get('families/fam-anon/budgets/b1'), undefined);
  assert.equal(db.store.get('familyInvites/LEGACYCODE'), undefined);
  assert.equal(db.store.get('familyInvites/ACTIVE1234'), undefined);
  assert.equal(db.store.get('familyInvites/OLDREVOKED'), undefined);
  assert.equal(db.store.get('familyInvites/OLDUSED123'), undefined);
  assert.equal(db.store.get('inviteRateLimits/generate_anon1'), undefined);
  assert.equal(db.store.get('inviteRateLimits/redeem_anon1'), undefined);
  assert.equal(storageFiles.size, 0);
  assert.deepEqual(deletedAuthUsers, ['anon1']);
});

test('ownership transfer updates next owner user role, empty-family owner deletion cleans family, and concurrent invite join is blocked', async () => {
  const { db, bucket, auth, storageFiles } = createDeletionFakeInfra();

  // Case A: Multi-member transfer updates users/{u2}.role to 'owner' & keeps Family PRO
  db.store.set('users/u1', { uid: 'u1', familyId: 'fam-pro', role: 'owner' });
  db.store.set('users/u2', { uid: 'u2', familyId: 'fam-pro', role: 'member' });
  db.store.set('families/fam-pro', {
    ownerId: 'u1',
    createdBy: 'u1',
    memberUids: ['u1', 'u2'],
    memberIds: ['u1', 'u2'],
  });
  db.store.set('subscriptionStates/production_u2', {
    uid: 'u2',
    environment: 'PRODUCTION',
    isActive: true,
    expiresAtMs: Date.parse('2099-01-01T00:00:00Z'),
  });
  storageFiles.add('families/fam-pro/vault/deed.pdf');

  const resMulti = await executeAccountDeletion({ db, bucket, auth, uid: 'u1', nowFn: () => NOW });
  assert.equal(resMulti.status, 'completed');
  assert.deepEqual(resMulti.updatedFamilyIds, ['fam-pro']);
  assert.equal(db.store.get('families/fam-pro').ownerId, 'u2');
  assert.equal(db.store.get('users/u2').role, 'owner');
  assert.equal(db.store.get('familyEntitlements/fam-pro').isAdFree, true);
  assert.equal(storageFiles.has('families/fam-pro/vault/deed.pdf'), true);

  // Case B: Empty family discovered via ownerId only is deleted
  db.store.set('families/fam-empty', {
    ownerId: 'u3',
    createdBy: 'u3',
    memberUids: [],
    memberIds: [],
  });
  const resEmpty = await executeAccountDeletion({ db, bucket, auth, uid: 'u3', nowFn: () => NOW });
  assert.deepEqual(resEmpty.deletedFamilyIds, ['fam-empty']);
  assert.equal(db.store.get('families/fam-empty'), undefined);

  // Case C: Concurrent invite redemption / generation blocked once family deletionInProgress is set
  const inviteDb = createDeletionFakeInfra().db;
  inviteDb.store.set('users/u4', { uid: 'u4', familyId: 'fam-del', role: 'owner' });
  inviteDb.store.set('users/joiner', { uid: 'joiner', familyId: null, role: 'member' });
  inviteDb.store.set('families/fam-del', {
    ownerId: 'u4',
    createdBy: 'u4',
    memberUids: ['u4'],
    memberIds: ['u4'],
    activeInviteCode: 'CONC123456',
    deletionInProgress: true,
  });
  inviteDb.store.set('familyInvites/CONC123456', {
    code: 'CONC123456',
    familyId: 'fam-del',
    ownerId: 'u4',
    status: 'active',
    expiresAtMs: NOW + 60_000,
  });

  const genHandler = createGenerateFamilyInviteHandler({ db: inviteDb, nowFn: () => NOW });
  const redeemHandler = createRedeemFamilyInviteHandler({
    db: inviteDb,
    nowFn: () => NOW,
    recomputeEntitlement: async () => ({ status: 'unchanged' }),
  });

  await assert.rejects(
    () => genHandler({ auth: { uid: 'u4' }, data: { familyId: 'fam-del' } }),
    (err) => err.code === 'failed-precondition'
  );
  await assert.rejects(
    () => redeemHandler({ auth: { uid: 'joiner' }, data: { code: 'CONC123456' } }),
    (err) => err.code === 'failed-precondition'
  );
});
