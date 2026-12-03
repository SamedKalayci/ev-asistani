'use strict';

const fs = require('node:fs');
const path = require('node:path');
const test = require('node:test');
const assert = require('node:assert/strict');
const {
  createSubscriptionStateTriggerHandler,
  createFamilyMembershipTriggerHandler,
  createSyncSubscriptionEntitlementHandler,
} = require('../src/family_entitlement_sync');

function createInMemoryFirestore() {
  const store = new Map();
  let lock = Promise.resolve();
  let writeCount = 0;

  function makeRef(path) {
    return { path, id: path.split('/').pop() };
  }

  return {
    store,
    getWriteCount: () => writeCount,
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
                if (!path.startsWith(`${name}/`)) continue;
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
          writeCount++;
          if (op.type === 'set') store.set(op.path, op.data);
          else store.delete(op.path);
        }
        return result;
      });
      lock = run.catch(() => {});
      return run;
    },
  };
}

const NOW = Date.parse('2026-12-01T00:00:00Z');
const FUTURE = Date.parse('2099-01-01T00:00:00Z');
const PAST = Date.parse('2020-01-01T00:00:00Z');

test('activates on production subscription, ignores sandbox, and handles multi-subscriber expiry/departure', async () => {
  const db = createInMemoryFirestore();
  db.store.set('families/fam-1', { memberUids: ['u1', 'u2'], isAdFree: false });

  const onSub = createSubscriptionStateTriggerHandler({ db, nowFn: () => NOW });
  const onFam = createFamilyMembershipTriggerHandler({ db, nowFn: () => NOW });

  // Sandbox must be ignored
  db.store.set('subscriptionStates/sandbox_u1', {
    uid: 'u1',
    environment: 'SANDBOX',
    isActive: true,
    expiresAtMs: FUTURE,
  });
  const sandboxRes = await onSub({ params: { docId: 'sandbox_u1' } });
  assert.equal(sandboxRes.status, 'ignored_sandbox');
  assert.equal(db.store.get('familyEntitlements/fam-1'), undefined);

  // u1 and u2 both active in PRODUCTION
  db.store.set('subscriptionStates/production_u1', {
    uid: 'u1',
    environment: 'PRODUCTION',
    isActive: true,
    expiresAtMs: FUTURE,
  });
  db.store.set('subscriptionStates/production_u2', {
    uid: 'u2',
    environment: 'PRODUCTION',
    isActive: true,
    expiresAtMs: FUTURE,
  });
  await onSub({ params: { docId: 'production_u1' } });

  let ent = db.store.get('familyEntitlements/fam-1');
  assert.equal(ent.isAdFree, true);
  assert.deepEqual(ent.activeSubscriberUids, ['u1', 'u2']);

  // Redundant recompute must skip write
  const writesBefore = db.getWriteCount();
  const redundant = await onSub({ params: { docId: 'production_u2' } });
  assert.equal(redundant.updatedFamilies[0].status, 'unchanged');
  assert.equal(db.getWriteCount(), writesBefore);

  // u1 expires -> u2 keeps family ad-free
  db.store.set('subscriptionStates/production_u1', {
    uid: 'u1',
    environment: 'PRODUCTION',
    isActive: false,
    expiresAtMs: PAST,
  });
  await onSub({ params: { docId: 'production_u1' } });
  ent = db.store.get('familyEntitlements/fam-1');
  assert.equal(ent.isAdFree, true);
  assert.deepEqual(ent.activeSubscriberUids, ['u2']);

  // u2 leaves family -> family becomes free (isAdFree: false)
  const beforeFam = { exists: true, data: () => ({ memberUids: ['u1', 'u2'] }) };
  db.store.set('families/fam-1', { memberUids: ['u1'], isAdFree: false });
  const afterFam = { exists: true, data: () => ({ memberUids: ['u1'] }) };
  await onFam({ params: { familyId: 'fam-1' }, data: { before: beforeFam, after: afterFam } });
  ent = db.store.get('familyEntitlements/fam-1');
  assert.equal(ent.isAdFree, false);
  assert.deepEqual(ent.activeSubscriberUids, []);
});

test('skips irrelevant family updates, preserves legacyAdFree, and deletes on family removal', async () => {
  const db = createInMemoryFirestore();
  db.store.set('families/fam-2', {
    familyName: 'Evim',
    memberUids: ['u3'],
    legacyAdFree: true,
    isAdFree: true,
  });

  const onFam = createFamilyMembershipTriggerHandler({ db, nowFn: () => NOW });

  // Unrelated rename -> skipped without touching familyEntitlements
  const renameRes = await onFam({
    params: { familyId: 'fam-2' },
    data: {
      before: { exists: true, data: () => ({ familyName: 'Old', memberUids: ['u3'], legacyAdFree: true }) },
      after: { exists: true, data: () => ({ familyName: 'Evim', memberUids: ['u3'], legacyAdFree: true }) },
    },
  });
  assert.equal(renameRes.status, 'skipped_irrelevant');

  // Legacy flag is tracked separately and does NOT mark unverified legacyAdFree as verified isAdFree
  const createRes = await onFam({
    params: { familyId: 'fam-2' },
    data: {
      before: { exists: false, data: () => undefined },
      after: { exists: true, data: () => ({ familyName: 'Evim', memberUids: ['u3'], legacyAdFree: true }) },
    },
  });
  assert.equal(createRes.isAdFree, false);
  assert.equal(db.store.get('familyEntitlements/fam-2').verifiedAdFree, false);
  assert.equal(db.store.get('familyEntitlements/fam-2').legacyCompatibilityAdFree, true);
  assert.equal(db.store.get('families/fam-2').isAdFree, true);

  // Deleting family deletes computed entitlement
  db.store.delete('families/fam-2');
  const delRes = await onFam({
    params: { familyId: 'fam-2' },
    data: {
      before: { exists: true, data: () => ({ memberUids: ['u3'] }) },
      after: { exists: false, data: () => undefined },
    },
  });
  assert.equal(delRes.status, 'deleted');
  assert.equal(db.store.get('familyEntitlements/fam-2'), undefined);
});

test('firestore.rules restricts familyEntitlements to member get only with no overlapping bypass', () => {
  const rulesPath = path.resolve(__dirname, '../../firestore.rules');
  const rules = fs.readFileSync(rulesPath, 'utf8');
  const blockMatch = rules.match(/match \/familyEntitlements\/\{familyId\}\s*\{([\s\S]*?)\}/);
  assert.ok(blockMatch, 'familyEntitlements match block must exist');
  const block = blockMatch[1];

  assert.match(block, /allow get:\s*if isFamilyMember\(familyId\);/);
  assert.match(block, /allow list:\s*if false;/);
  assert.match(block, /allow create, update, delete:\s*if false;/);
  assert.doesNotMatch(rules, /match \/\*\*|match \/\{document=\*\*\}/);
});

test('firestore.rules blocks client writes to protected billing and legacy fields', () => {
  const rulesPath = path.resolve(__dirname, '../../firestore.rules');
  const rules = fs.readFileSync(rulesPath, 'utf8');

  for (const field of ['isAdFree', 'isPremium', 'legacyAdFree', 'premiumPurchasedAt', 'subscriptionActive']) {
    assert.match(rules, new RegExp(`'${field}'`));
  }

  const usersBlock = rules.match(/match \/users\/\{userId\}\s*\{([\s\S]*?)allow delete:/);
  assert.ok(usersBlock, 'users match block must exist');
  assert.match(usersBlock[1], /allow create:\s*if isOwner\(userId\)\s*&&\s*!hasProtectedBillingFields\(request\.resource\.data\);/);
  assert.match(usersBlock[1], /allow update:\s*if !modifiesProtectedBillingFields\(\)/);

  const familiesBlock = rules.match(/match \/families\/\{familyId\}\s*\{([\s\S]*?)match \/\{subcollection\}/);
  assert.ok(familiesBlock, 'families match block must exist');
  assert.match(familiesBlock[1], /!hasProtectedBillingFields\(request\.resource\.data\)/);
  assert.match(familiesBlock[1], /!modifiesProtectedBillingFields\(\)/);
  assert.doesNotMatch(familiesBlock[1], /hasOnly\(\[[^\]]*'(isAdFree|isPremium)'/);
});

test('newly joined free member inherits active family ad-free status and backfill recovers missing RC state', async () => {
  const db = createInMemoryFirestore();
  db.store.set('families/fam-join', {
    memberUids: ['userA'],
    isAdFree: false,
  });

  const onFamWithApi = createFamilyMembershipTriggerHandler({
    db,
    nowFn: () => NOW,
    getApiKey: () => 'rc-api-key',
    fetchImpl: async (url) => ({
      ok: true,
      status: url.includes('userA') ? 200 : 404,
      json: async () => ({
        subscriber: {
          entitlements: {
            pro: {
              expires_date: '2099-01-01T00:00:00Z',
              product_identifier: 'ev_pro_yearly',
            },
          },
          subscriptions: {
            ev_pro_yearly: {
              is_sandbox: false,
              store: 'app_store',
            },
          },
        },
      }),
    }),
  });

  // User A creates family before webhook populated subscriptionStates -> API backfill unlocks family
  const createRes = await onFamWithApi({
    params: { familyId: 'fam-join' },
    data: {
      before: { exists: false, data: () => undefined },
      after: { exists: true, data: () => ({ memberUids: ['userA'] }) },
    },
  });
  assert.equal(createRes.isAdFree, true);
  assert.deepEqual(createRes.activeSubscriberUids, ['userA']);
  assert.equal(db.store.get('subscriptionStates/production_userA').isActive, true);

  // Free guest User B joins family -> inherits ad-free without gaining subscription ownership
  db.store.set('families/fam-join', {
    memberUids: ['userA', 'userB'],
    isAdFree: false,
  });
  const joinRes = await onFamWithApi({
    params: { familyId: 'fam-join' },
    data: {
      before: { exists: true, data: () => ({ memberUids: ['userA'] }) },
      after: { exists: true, data: () => ({ memberUids: ['userA', 'userB'] }) },
    },
  });
  assert.equal(joinRes.isAdFree, true);
  assert.deepEqual(joinRes.activeSubscriberUids, ['userA']);
  assert.equal(db.store.get('familyEntitlements/fam-join').memberCount, 2);
});

test('syncSubscriptionEntitlement enforces auth, isolates sandbox, rate-limits, and avoids trigger loops', async () => {
  const db = createInMemoryFirestore();
  db.store.set('families/fam-tf', {
    memberUids: ['userA', 'userB'],
    isAdFree: false,
  });

  let apiCalls = 0;
  let isSandboxPurchase = true;
  let currentNowMs = NOW;

  const syncHandler = createSyncSubscriptionEntitlementHandler({
    db,
    getApiKey: () => 'rc-api-key',
    nowFn: () => currentNowMs,
    cooldownMs: 30 * 1000,
    fetchImpl: async () => {
      apiCalls++;
      return {
        ok: true,
        status: 200,
        json: async () => ({
          subscriber: {
            entitlements: {
              remove_ads: {
                expires_date: '2099-01-01T00:00:00Z',
                product_identifier: 'ev_pro_yearly',
              },
            },
            subscriptions: {
              ev_pro_yearly: {
                is_sandbox: isSandboxPurchase,
                store: 'app_store',
              },
            },
          },
        }),
      };
    },
  });

  // Unauthenticated caller must be rejected
  await assert.rejects(() => syncHandler({ auth: null }), { code: 'unauthenticated' });

  // Sandbox purchase is recorded for observability but NEVER grants family-wide ad-free
  const sandboxResult = await syncHandler({ auth: { uid: 'userA' }, data: { uid: 'victimUid' } });
  assert.equal(sandboxResult.status, 'synced');
  assert.equal(sandboxResult.uid, 'userA');
  assert.equal(sandboxResult.isProductionActive, false);
  assert.equal(sandboxResult.isSandboxActive, true);
  assert.equal(db.store.get('subscriptionStates/sandbox_userA').isActive, true);
  assert.equal(db.store.get('familyEntitlements/fam-tf').isAdFree, false);
  assert.deepEqual(db.store.get('familyEntitlements/fam-tf').activeSubscriberUids, []);
  assert.equal(apiCalls, 1);

  // Immediate repeat call within cooldown is rate-limited with zero RevenueCat API calls
  const rateLimited = await syncHandler({ auth: { uid: 'userA' } });
  assert.equal(rateLimited.status, 'rate_limited');
  assert.equal(apiCalls, 1);

  // After cooldown expires, PRODUCTION purchase activates family entitlement
  currentNowMs += 31 * 1000;
  isSandboxPurchase = false;
  const prodResult = await syncHandler({ auth: { uid: 'userA' } });
  assert.equal(prodResult.status, 'synced');
  assert.equal(prodResult.isProductionActive, true);
  assert.equal(db.store.get('subscriptionStates/production_userA').isActive, true);
  assert.equal(db.store.get('familyEntitlements/fam-tf').isAdFree, true);
  assert.equal(db.store.get('familyEntitlements/fam-tf').verifiedAdFree, true);
  assert.deepEqual(db.store.get('familyEntitlements/fam-tf').activeSubscriberUids, ['userA']);
  assert.equal(apiCalls, 2);

  // Semantically identical subscriptionState write skips redundant recompute
  const onSub = createSubscriptionStateTriggerHandler({ db, nowFn: () => currentNowMs });
  const unchangedSubRes = await onSub({
    params: { docId: 'production_userA' },
    data: {
      before: {
        exists: true,
        data: () => ({ environment: 'PRODUCTION', isActive: true, expiresAtMs: FUTURE, verifiedAtMs: currentNowMs - 5000 }),
      },
      after: {
        exists: true,
        data: () => ({ environment: 'PRODUCTION', isActive: true, expiresAtMs: FUTURE, verifiedAtMs: currentNowMs }),
      },
    },
  });
  assert.equal(unchangedSubRes.status, 'skipped_unchanged');

  // When subscriber leaves, family returns to free
  db.store.set('families/fam-tf', { memberUids: ['userB'], isAdFree: false });
  const onFam = createFamilyMembershipTriggerHandler({ db, nowFn: () => currentNowMs });
  const afterLeave = await onFam({
    params: { familyId: 'fam-tf' },
    data: {
      before: { exists: true, data: () => ({ memberUids: ['userA', 'userB'] }) },
      after: { exists: true, data: () => ({ memberUids: ['userB'] }) },
    },
  });
  assert.equal(afterLeave.isAdFree, false);
  assert.deepEqual(afterLeave.activeSubscriberUids, []);
});
