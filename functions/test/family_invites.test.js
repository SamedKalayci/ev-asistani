'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');

const {
  INVITE_ALPHABET,
  INVITE_CODE_LENGTH,
  INVITE_TTL_MS,
  FallbackHttpsError,
  generateSecureInviteCode,
  createGenerateFamilyInviteHandler,
  createRedeemFamilyInviteHandler,
} = require('../src/family_invites');

function cloneValue(val) {
  if (val === null || val === undefined || typeof val !== 'object') return val;
  if (Array.isArray(val)) return val.map(cloneValue);
  const out = {};
  for (const [k, v] of Object.entries(val)) {
    out[k] = cloneValue(v);
  }
  return out;
}

function createInMemoryFirestore(initial = {}) {
  const store = new Map();
  for (const [col, docs] of Object.entries(initial)) {
    const colMap = new Map();
    for (const [id, data] of Object.entries(docs)) {
      colMap.set(id, cloneValue(data));
    }
    store.set(col, colMap);
  }

  function ensureCollection(name) {
    if (!store.has(name)) store.set(name, new Map());
    return store.get(name);
  }

  function makeDocRef(collectionName, docId) {
    return {
      id: docId,
      path: `${collectionName}/${docId}`,
      async get() {
        const col = ensureCollection(collectionName);
        if (!col.has(docId)) return { exists: false, id: docId, data: () => undefined };
        const data = cloneValue(col.get(docId));
        return { exists: true, id: docId, data: () => cloneValue(data) };
      },
      async set(data, options = {}) {
        const col = ensureCollection(collectionName);
        if (options && options.merge && col.has(docId)) {
          col.set(docId, { ...cloneValue(col.get(docId)), ...cloneValue(data) });
        } else {
          col.set(docId, cloneValue(data));
        }
      },
      async update(data) {
        const col = ensureCollection(collectionName);
        if (!col.has(docId)) throw new Error(`Missing doc ${collectionName}/${docId}`);
        col.set(docId, { ...cloneValue(col.get(docId)), ...cloneValue(data) });
      },
    };
  }

  let txQueue = Promise.resolve();

  return {
    collection(name) {
      return {
        doc(id) {
          return makeDocRef(name, id);
        },
        async get() {
          const col = ensureCollection(name);
          const docs = Array.from(col.entries()).map(([id, data]) => ({
            id,
            exists: true,
            data: () => cloneValue(data),
          }));
          return { docs, size: docs.length };
        },
      };
    },
    runTransaction(fn) {
      const run = txQueue.then(async () => {
        const stagedOps = [];
        const tx = {
          async get(ref) {
            return ref.get();
          },
          set(ref, data, options) {
            stagedOps.push({ type: 'set', ref, data: cloneValue(data), options });
          },
          update(ref, data) {
            stagedOps.push({ type: 'update', ref, data: cloneValue(data) });
          },
        };
        const result = await fn(tx);
        for (const op of stagedOps) {
          if (op.type === 'set') {
            await op.ref.set(op.data, op.options);
          } else {
            await op.ref.update(op.data);
          }
        }
        return result;
      });
      txQueue = run.catch(() => {});
      return run;
    },
    _dump(collectionName, docId) {
      const col = store.get(collectionName);
      if (!col || !col.has(docId)) return null;
      return cloneValue(col.get(docId));
    },
  };
}

test('generateSecureInviteCode returns 10 chars strictly within INVITE_ALPHABET', () => {
  for (let i = 0; i < 25; i++) {
    const code = generateSecureInviteCode();
    assert.equal(code.length, INVITE_CODE_LENGTH);
    for (const ch of code) {
      assert.equal(INVITE_ALPHABET.includes(ch), true, `Unexpected char ${ch}`);
    }
  }
});

test('generateFamilyInviteCode enforces auth, owner-only access, 15-min TTL, and revokes previous code', async () => {
  let nowMs = 1_700_000_000_000;
  const db = createInMemoryFirestore({
    users: {
      owner1: { uid: 'owner1', familyId: 'fam1', role: 'owner' },
      member1: { uid: 'member1', familyId: 'fam1', role: 'member' },
    },
    families: {
      fam1: {
        familyId: 'fam1',
        familyName: 'Test Ev',
        ownerId: 'owner1',
        createdBy: 'owner1',
        memberUids: ['owner1', 'member1'],
        memberIds: ['owner1', 'member1'],
        inviteCode: 'LEGACY1234',
      },
    },
    familyInvites: {
      LEGACY1234: { familyId: 'fam1', ownerId: 'owner1' },
    },
  });

  const seq = ['CODE111111', 'CODE222222'];
  const generateHandler = createGenerateFamilyInviteHandler({
    db,
    nowFn: () => nowMs,
    generateCode: () => seq.shift() || 'FALLBACK99',
    HttpsErrorImpl: FallbackHttpsError,
  });

  // Unauthenticated rejected
  await assert.rejects(
    () => generateHandler({ auth: null, data: { familyId: 'fam1' } }),
    (err) => err.code === 'unauthenticated'
  );

  // Non-owner member rejected
  await assert.rejects(
    () => generateHandler({ auth: { uid: 'member1' }, data: { familyId: 'fam1' } }),
    (err) => err.code === 'permission-denied' && err.details?.reason === 'permission-denied'
  );

  // Owner generates first code -> revokes LEGACY1234
  const first = await generateHandler({ auth: { uid: 'owner1' }, data: { familyId: 'fam1' } });
  assert.equal(first.code, 'CODE111111');
  assert.equal(first.familyId, 'fam1');
  assert.equal(first.expiresAtMs, nowMs + INVITE_TTL_MS);
  assert.equal(db._dump('familyInvites', 'LEGACY1234').status, 'revoked');
  assert.equal(db._dump('familyInvites', 'CODE111111').status, 'active');

  // Existing members remain completely untouched
  assert.deepEqual(db._dump('families', 'fam1').memberUids, ['owner1', 'member1']);
  assert.equal(db._dump('families', 'fam1').activeInviteCode, 'CODE111111');

  // Generating a second code invalidates CODE111111
  nowMs += 10_000;
  const second = await generateHandler({ auth: { uid: 'owner1' }, data: { familyId: 'fam1' } });
  assert.equal(second.code, 'CODE222222');
  assert.equal(db._dump('familyInvites', 'CODE111111').status, 'revoked');
  assert.equal(db._dump('familyInvites', 'CODE222222').status, 'active');
  assert.equal(db._dump('families', 'fam1').activeInviteCode, 'CODE222222');
});

test('redeemFamilyInviteCode handles success, PRO sync trigger, invalid/expired/revoked/used states, and preserves existing members', async () => {
  let nowMs = 1_700_000_000_000;
  const db = createInMemoryFirestore({
    users: {
      owner1: { uid: 'owner1', familyId: 'fam1', role: 'owner' },
      guest1: { uid: 'guest1', familyId: null, role: 'member' },
      guest2: { uid: 'guest2', familyId: null, role: 'member' },
      otherFamUser: { uid: 'otherFamUser', familyId: 'fam-other', role: 'owner' },
    },
    families: {
      fam1: {
        familyId: 'fam1',
        familyName: 'Pro Ev',
        ownerId: 'owner1',
        createdBy: 'owner1',
        memberUids: ['owner1'],
        memberIds: ['owner1'],
      },
    },
    familyInvites: {
      PERMANENT1: { familyId: 'fam1', ownerId: 'owner1' },
    },
  });

  const recomputedCalls = [];
  const generateHandler = createGenerateFamilyInviteHandler({
    db,
    nowFn: () => nowMs,
    generateCode: () => 'JOINABLE10',
    HttpsErrorImpl: FallbackHttpsError,
  });

  const redeemHandler = createRedeemFamilyInviteHandler({
    db,
    nowFn: () => nowMs,
    recomputeEntitlement: async (_db, famId, opts) => {
      recomputedCalls.push({ famId, env: opts.entitlementEnvironment });
      return { status: 'updated', changed: true };
    },
    getEntitlementEnvironment: () => 'PRODUCTION',
    HttpsErrorImpl: FallbackHttpsError,
  });

  // Unauthenticated denied
  await assert.rejects(
    () => redeemHandler({ auth: null, data: { code: 'JOINABLE10' } }),
    (err) => err.code === 'unauthenticated'
  );

  // Legacy permanent doc without expiresAtMs is rejected as expired
  await assert.rejects(
    () => redeemHandler({ auth: { uid: 'guest1' }, data: { code: 'PERMANENT1' } }),
    (err) => err.details?.reason === 'invite-expired'
  );

  // Malformed / missing code -> invite-invalid
  await assert.rejects(
    () => redeemHandler({ auth: { uid: 'guest1' }, data: { code: 'BAD' } }),
    (err) => err.details?.reason === 'invite-invalid'
  );
  await assert.rejects(
    () => redeemHandler({ auth: { uid: 'guest1' }, data: { code: 'NOTEXIST99' } }),
    (err) => err.details?.reason === 'invite-invalid'
  );

  // Generate fresh active code
  const inv = await generateHandler({ auth: { uid: 'owner1' }, data: { familyId: 'fam1' } });
  assert.equal(inv.code, 'JOINABLE10');

  // Already in another family -> already-in-family (code stays active!)
  await assert.rejects(
    () => redeemHandler({ auth: { uid: 'otherFamUser' }, data: { code: 'JOINABLE10' } }),
    (err) => err.details?.reason === 'already-in-family'
  );
  assert.equal(db._dump('familyInvites', 'JOINABLE10').status, 'active');

  // Already a member -> already-member
  await assert.rejects(
    () => redeemHandler({ auth: { uid: 'owner1' }, data: { code: 'JOINABLE10' } }),
    (err) => err.details?.reason === 'already-member'
  );

  // Guest1 redeems valid code successfully
  const joined = await redeemHandler({
    auth: { uid: 'guest1' },
    data: { code: '  joinable10 ', familyRole: '🏠 Ev Arkadaşı' },
  });
  assert.equal(joined.status, 'joined');
  assert.equal(joined.familyId, 'fam1');
  assert.deepEqual(db._dump('families', 'fam1').memberUids, ['owner1', 'guest1']);
  assert.equal(db._dump('families', 'fam1').activeInviteCode, null);
  assert.equal(db._dump('users', 'guest1').familyId, 'fam1');
  assert.equal(db._dump('users', 'guest1').familyRole, '🏠 Ev Arkadaşı');
  assert.equal(db._dump('familyInvites', 'JOINABLE10').status, 'used');
  assert.equal(db._dump('familyInvites', 'JOINABLE10').usedBy, 'guest1');
  assert.deepEqual(recomputedCalls, [{ famId: 'fam1', env: 'PRODUCTION' }]);

  // Re-using single-use code -> invite-used
  await assert.rejects(
    () => redeemHandler({ auth: { uid: 'guest2' }, data: { code: 'JOINABLE10' } }),
    (err) => err.details?.reason === 'invite-used'
  );

  // Expired code -> invite-expired, existing members (owner1, guest1) stay unaffected
  const gen2 = createGenerateFamilyInviteHandler({
    db,
    nowFn: () => nowMs,
    generateCode: () => 'EXPIRING10',
    HttpsErrorImpl: FallbackHttpsError,
  });
  await gen2({ auth: { uid: 'owner1' }, data: { familyId: 'fam1' } });
  nowMs += INVITE_TTL_MS + 1;
  await assert.rejects(
    () => redeemHandler({ auth: { uid: 'guest2' }, data: { code: 'EXPIRING10' } }),
    (err) => err.details?.reason === 'invite-expired'
  );
  assert.deepEqual(db._dump('families', 'fam1').memberUids, ['owner1', 'guest1']);
});

test('concurrent redeemFamilyInviteCode attempts allow strictly one winner', async () => {
  const nowMs = 1_700_000_000_000;
  const db = createInMemoryFirestore({
    users: {
      owner1: { uid: 'owner1', familyId: 'fam1', role: 'owner' },
      racer1: { uid: 'racer1', familyId: null, role: 'member' },
      racer2: { uid: 'racer2', familyId: null, role: 'member' },
    },
    families: {
      fam1: {
        familyId: 'fam1',
        familyName: 'Race Ev',
        ownerId: 'owner1',
        createdBy: 'owner1',
        memberUids: ['owner1'],
        memberIds: ['owner1'],
      },
    },
  });

  const generateHandler = createGenerateFamilyInviteHandler({
    db,
    nowFn: () => nowMs,
    generateCode: () => 'RACECODE10',
    HttpsErrorImpl: FallbackHttpsError,
  });
  const redeemHandler = createRedeemFamilyInviteHandler({
    db,
    nowFn: () => nowMs,
    recomputeEntitlement: async () => ({ status: 'unchanged', changed: false }),
    HttpsErrorImpl: FallbackHttpsError,
  });

  await generateHandler({ auth: { uid: 'owner1' }, data: { familyId: 'fam1' } });

  const results = await Promise.allSettled([
    redeemHandler({ auth: { uid: 'racer1' }, data: { code: 'RACECODE10' } }),
    redeemHandler({ auth: { uid: 'racer2' }, data: { code: 'RACECODE10' } }),
  ]);

  const fulfilled = results.filter((r) => r.status === 'fulfilled');
  const rejected = results.filter((r) => r.status === 'rejected');
  assert.equal(fulfilled.length, 1);
  assert.equal(rejected.length, 1);
  assert.equal(rejected[0].reason.details?.reason, 'invite-used');
  assert.equal(db._dump('families', 'fam1').memberUids.length, 2);
});

test('rate limiting protects both invite generation and invite redemption', async () => {
  const nowMs = 1_700_000_000_000;
  let seq = 0;
  const db = createInMemoryFirestore({
    users: {
      owner1: { uid: 'owner1', familyId: 'fam1', role: 'owner' },
      attacker: { uid: 'attacker', familyId: null, role: 'member' },
    },
    families: {
      fam1: {
        familyId: 'fam1',
        familyName: 'Rate Ev',
        ownerId: 'owner1',
        createdBy: 'owner1',
        memberUids: ['owner1'],
        memberIds: ['owner1'],
      },
    },
  });

  const generateHandler = createGenerateFamilyInviteHandler({
    db,
    nowFn: () => nowMs,
    generateCode: () => `CODE00000${++seq}`,
    rateLimitConfig: { maxAttempts: 2, windowMs: 60_000 },
    HttpsErrorImpl: FallbackHttpsError,
  });
  const redeemHandler = createRedeemFamilyInviteHandler({
    db,
    nowFn: () => nowMs,
    rateLimitConfig: { maxAttempts: 3, windowMs: 60_000 },
    recomputeEntitlement: async () => ({ status: 'unchanged', changed: false }),
    HttpsErrorImpl: FallbackHttpsError,
  });

  await generateHandler({ auth: { uid: 'owner1' }, data: { familyId: 'fam1' } });
  await generateHandler({ auth: { uid: 'owner1' }, data: { familyId: 'fam1' } });
  await assert.rejects(
    () => generateHandler({ auth: { uid: 'owner1' }, data: { familyId: 'fam1' } }),
    (err) => err.code === 'resource-exhausted' && err.details?.reason === 'rate-limited'
  );

  for (let i = 0; i < 3; i++) {
    await assert.rejects(
      () => redeemHandler({ auth: { uid: 'attacker' }, data: { code: 'BADCODE123' } }),
      (err) => err.details?.reason === 'invite-invalid'
    );
  }
  await assert.rejects(
    () => redeemHandler({ auth: { uid: 'attacker' }, data: { code: 'BADCODE123' } }),
    (err) => err.code === 'resource-exhausted' && err.details?.reason === 'rate-limited'
  );
});
