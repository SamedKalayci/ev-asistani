'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const { createDeleteUserAccountHandler } = require('../src/account_deletion');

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
