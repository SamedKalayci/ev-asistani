'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const {
  evaluateSubscriberState,
  createRevenueCatWebhookHandler,
} = require('../src/revenuecat_webhook');

function createInMemoryFirestore() {
  const store = new Map();
  let lock = Promise.resolve();

  function makeRef(path) {
    return {
      path,
      id: path.split('/').pop(),
    };
  }

  return {
    store,
    collection(name) {
      return {
        doc(id) {
          return makeRef(`${name}/${id}`);
        },
      };
    },
    async runTransaction(fn) {
      const run = lock.then(async () => {
        const writes = [];
        const tx = {
          async get(ref) {
            const data = store.get(ref.path);
            return {
              exists: data !== undefined,
              data: () => (data ? structuredClone(data) : undefined),
            };
          },
          set(ref, data) {
            writes.push({ path: ref.path, data: structuredClone(data) });
          },
        };
        const result = await fn(tx);
        for (const w of writes) {
          store.set(w.path, w.data);
        }
        return result;
      });
      lock = run.catch(() => {});
      return run;
    },
  };
}

function makeRes() {
  const res = {
    statusCode: 200,
    body: null,
    status(code) {
      res.statusCode = code;
      return res;
    },
    json(payload) {
      res.body = payload;
      return res;
    },
  };
  return res;
}

function makeRcPayload({ active = true, sandbox = false, productId = 'ev_pro_yearly' } = {}) {
  return {
    subscriber: {
      entitlements: {
        remove_ads: {
          expires_date: active ? '2099-01-01T00:00:00Z' : '2020-01-01T00:00:00Z',
          product_identifier: productId,
        },
      },
      subscriptions: {
        [productId]: {
          is_sandbox: sandbox,
          store: 'app_store',
        },
      },
    },
  };
}

test('rejects unauthorized requests with 401', async () => {
  const db = createInMemoryFirestore();
  const handler = createRevenueCatWebhookHandler({
    db,
    getWebhookSecret: () => 'top-secret',
    getApiKey: () => 'rc-key',
  });
  const res = makeRes();
  await handler({ method: 'POST', headers: { authorization: 'Bearer wrong' }, body: {} }, res);
  assert.equal(res.statusCode, 401);
});

test('verifies purchase/renewal, deduplicates, and guards out-of-order events', async () => {
  const db = createInMemoryFirestore();
  let apiActive = true;
  const handler = createRevenueCatWebhookHandler({
    db,
    getWebhookSecret: () => 'top-secret',
    getApiKey: () => 'rc-key',
    nowFn: () => Date.parse('2026-12-01T00:00:00Z'),
    fetchImpl: async () => ({
      ok: true,
      status: 200,
      json: async () => makeRcPayload({ active: apiActive }),
    }),
  });

  // 1. Initial purchase (ts=1000)
  let res = makeRes();
  await handler(
    {
      method: 'POST',
      headers: { authorization: 'Bearer top-secret' },
      body: {
        event: {
          id: 'evt-1',
          type: 'INITIAL_PURCHASE',
          environment: 'PRODUCTION',
          event_timestamp_ms: 1000,
          app_user_id: 'uid-1',
        },
      },
    },
    res
  );
  assert.equal(res.statusCode, 200);
  assert.equal(res.body.status, 'processed');
  assert.equal(db.store.get('subscriptionStates/production_uid-1').isActive, true);

  // 2. Duplicate event ignored
  res = makeRes();
  await handler(
    {
      method: 'POST',
      headers: { authorization: 'Bearer top-secret' },
      body: {
        event: {
          id: 'evt-1',
          type: 'INITIAL_PURCHASE',
          environment: 'PRODUCTION',
          event_timestamp_ms: 1000,
          app_user_id: 'uid-1',
        },
      },
    },
    res
  );
  assert.equal(res.body.status, 'duplicate');

  // 3. Expiration event (ts=3000)
  apiActive = false;
  res = makeRes();
  await handler(
    {
      method: 'POST',
      headers: { authorization: 'Bearer top-secret' },
      body: {
        event: {
          id: 'evt-2',
          type: 'EXPIRATION',
          environment: 'PRODUCTION',
          event_timestamp_ms: 3000,
          app_user_id: 'uid-1',
        },
      },
    },
    res
  );
  assert.equal(db.store.get('subscriptionStates/production_uid-1').isActive, false);

  // 4. Out-of-order older renewal (ts=2000) must NOT resurrect expired state
  apiActive = true;
  res = makeRes();
  await handler(
    {
      method: 'POST',
      headers: { authorization: 'Bearer top-secret' },
      body: {
        event: {
          id: 'evt-3',
          type: 'RENEWAL',
          environment: 'PRODUCTION',
          event_timestamp_ms: 2000,
          app_user_id: 'uid-1',
        },
      },
    },
    res
  );
  assert.deepEqual(res.body.skippedOutOfOrderUids, ['uid-1']);
  assert.equal(db.store.get('subscriptionStates/production_uid-1').isActive, false);
});

test('handles TRANSFER and isolates SANDBOX from PRODUCTION', async () => {
  const db = createInMemoryFirestore();
  const handler = createRevenueCatWebhookHandler({
    db,
    getWebhookSecret: () => 'top-secret',
    getApiKey: () => 'rc-key',
    nowFn: () => Date.parse('2026-12-01T00:00:00Z'),
    fetchImpl: async (url) => ({
      ok: true,
      status: 200,
      json: async () =>
        url.includes('uid-new')
          ? makeRcPayload({ active: true, sandbox: true })
          : makeRcPayload({ active: false, sandbox: true }),
    }),
  });

  const res = makeRes();
  await handler(
    {
      method: 'POST',
      headers: { authorization: 'Bearer top-secret' },
      body: {
        event: {
          id: 'evt-transfer',
          type: 'TRANSFER',
          environment: 'SANDBOX',
          event_timestamp_ms: 4000,
          transferred_from: ['uid-old'],
          transferred_to: ['uid-new'],
        },
      },
    },
    res
  );

  assert.equal(res.statusCode, 200);
  assert.equal(db.store.get('subscriptionStates/sandbox_uid-old').isActive, false);
  assert.equal(db.store.get('subscriptionStates/sandbox_uid-new').isActive, true);
  assert.equal(db.store.get('subscriptionStates/production_uid-new'), undefined);
});

test('evaluates grace_period_expires_date and non_subscriptions sandbox isolation', () => {
  const nowMs = Date.parse('2026-12-03T00:00:00Z');
  const gracePayload = {
    subscriber: {
      entitlements: {
        pro: {
          expires_date: '2026-12-01T00:00:00Z',
          grace_period_expires_date: '2026-12-10T00:00:00Z',
          product_identifier: 'ev_pro_monthly',
        },
      },
      subscriptions: {
        ev_pro_monthly: { is_sandbox: false, store: 'app_store' },
      },
    },
  };
  const graceEval = evaluateSubscriberState(gracePayload, 'PRODUCTION', nowMs);
  assert.equal(graceEval.isActive, true);
  assert.equal(graceEval.expiresAtMs, Date.parse('2026-12-10T00:00:00Z'));

  const lifetimeSandboxPayload = {
    subscriber: {
      entitlements: {
        remove_ads: {
          expires_date: null,
          product_identifier: 'ev_lifetime',
        },
      },
      subscriptions: {},
      non_subscriptions: {
        ev_lifetime: [{ is_sandbox: true, store: 'app_store' }],
      },
    },
  };
  assert.equal(evaluateSubscriberState(lifetimeSandboxPayload, 'PRODUCTION', nowMs).isActive, false);
  assert.equal(evaluateSubscriberState(lifetimeSandboxPayload, 'SANDBOX', nowMs).isActive, true);
});

test('ignores TEST events, blocks webhook recreation for deleted/deleting users, and allows TRANSFER to recreated email account', async () => {
  const db = createInMemoryFirestore();
  let fetchCalls = 0;

  const handler = createRevenueCatWebhookHandler({
    db,
    getWebhookSecret: () => 'top-secret',
    getApiKey: () => 'rc-key',
    nowFn: () => Date.parse('2026-12-08T00:00:00Z'),
    fetchImpl: async (url) => {
      fetchCalls++;
      if (url.includes('newUid')) {
        return { ok: true, status: 200, json: async () => makeRcPayload({ active: true, sandbox: false }) };
      }
      return { ok: true, status: 200, json: async () => makeRcPayload({ active: false, sandbox: false }) };
    },
  });

  // 1. TEST event is ignored without calling RC API or writing subscriptionStates
  let res = makeRes();
  await handler(
    {
      method: 'POST',
      headers: { authorization: 'Bearer top-secret' },
      body: {
        event: {
          id: 'evt-test-1',
          type: 'TEST',
          environment: 'SANDBOX',
          event_timestamp_ms: 1000,
          app_user_id: '0c11afe1-uuid',
        },
      },
    },
    res
  );
  assert.equal(res.statusCode, 200);
  assert.equal(res.body.status, 'ignored_test');
  assert.equal(fetchCalls, 0);
  assert.equal(db.store.get('subscriptionStates/sandbox_0c11afe1-uuid'), undefined);
  assert.equal(db.store.get('revenueCatWebhookEvents/evt-test-1'), undefined);

  // 2. Post-deletion and concurrent in_progress users MUST NOT get subscriptionStates recreated
  db.store.set('accountDeletionJobs/deletedUid', { uid: 'deletedUid', status: 'completed' });
  db.store.set('accountDeletionJobs/deletingUid', { uid: 'deletingUid', status: 'in_progress' });

  res = makeRes();
  await handler(
    {
      method: 'POST',
      headers: { authorization: 'Bearer top-secret' },
      body: {
        event: {
          id: 'evt-post-del-1',
          type: 'RENEWAL',
          environment: 'PRODUCTION',
          event_timestamp_ms: 2000,
          app_user_id: 'deletedUid',
        },
      },
    },
    res
  );
  assert.equal(res.statusCode, 200);
  assert.deepEqual(res.body.skippedDeletedUids, ['deletedUid']);
  assert.equal(db.store.get('subscriptionStates/production_deletedUid'), undefined);

  res = makeRes();
  await handler(
    {
      method: 'POST',
      headers: { authorization: 'Bearer top-secret' },
      body: {
        event: {
          id: 'evt-concurrent-del-1',
          type: 'INITIAL_PURCHASE',
          environment: 'PRODUCTION',
          event_timestamp_ms: 2500,
          app_user_id: 'deletingUid',
        },
      },
    },
    res
  );
  assert.equal(res.statusCode, 200);
  assert.deepEqual(res.body.skippedDeletedUids, ['deletingUid']);
  assert.equal(db.store.get('subscriptionStates/production_deletingUid'), undefined);

  // 3. TRANSFER after deleting account and recreating with same email (newUid) preserves newUid and skips deletedUid
  res = makeRes();
  await handler(
    {
      method: 'POST',
      headers: { authorization: 'Bearer top-secret' },
      body: {
        event: {
          id: 'evt-transfer-recreate',
          type: 'TRANSFER',
          environment: 'PRODUCTION',
          event_timestamp_ms: 3000,
          transferred_from: ['deletedUid'],
          transferred_to: ['newUid'],
        },
      },
    },
    res
  );
  assert.equal(res.statusCode, 200);
  assert.deepEqual(res.body.skippedDeletedUids, ['deletedUid']);
  assert.deepEqual(res.body.updatedUids, ['newUid']);
  assert.equal(db.store.get('subscriptionStates/production_deletedUid'), undefined);
  assert.equal(db.store.get('subscriptionStates/production_newUid').isActive, true);
});
