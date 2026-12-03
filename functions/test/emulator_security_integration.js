'use strict';

const fs = require('node:fs');
const http = require('node:http');
const path = require('node:path');
const test = require('node:test');
const assert = require('node:assert/strict');

const { initializeApp, getApps } = require('firebase-admin/app');
const { getAuth } = require('firebase-admin/auth');
const { getFirestore } = require('firebase-admin/firestore');
const { getStorage } = require('firebase-admin/storage');

const PROJECT_ID = 'demo-ev-asistani';
const BUCKET_NAME = `${PROJECT_ID}.appspot.com`;
const AUTH_HOST = process.env.FIREBASE_AUTH_EMULATOR_HOST || '127.0.0.1:9099';
const FIRESTORE_HOST = process.env.FIRESTORE_EMULATOR_HOST || '127.0.0.1:8080';
const STORAGE_HOST = process.env.FIREBASE_STORAGE_EMULATOR_HOST || '127.0.0.1:9199';
const FUNCTIONS_BASE = `http://127.0.0.1:5001/${PROJECT_ID}/europe-west1`;
const WEBHOOK_SECRET = 'dummy-local-webhook-secret';
const RC_API_KEY = 'dummy-local-rc-api-key';
const MOCK_RC_PORT = Number(process.env.MOCK_RC_PORT || '19876');

const ROOT_DIR = path.resolve(__dirname, '../..');
const STRICT_RULES_PATH = path.join(ROOT_DIR, 'firestore.rules');
const COMPAT_RULES_PATH = path.join(ROOT_DIR, 'firestore.rules.compat');

if (getApps().length === 0) {
  initializeApp({
    projectId: PROJECT_ID,
    storageBucket: BUCKET_NAME,
  });
}

const adminAuth = getAuth();
const adminDb = getFirestore();
const adminBucket = getStorage().bucket(BUCKET_NAME);

// ── Mock RevenueCat HTTP Server ───────────────────────────────────────────────

const mockRcState = {
  calls: [],
  byUid: new Map(),
};

function startMockRevenueCatServer() {
  return new Promise((resolve, reject) => {
    const server = http.createServer((req, res) => {
      const auth = req.headers.authorization || '';
      if (auth !== `Bearer ${RC_API_KEY}`) {
        res.writeHead(401, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ error: 'unauthorized' }));
        return;
      }

      const url = new URL(req.url, `http://127.0.0.1:${MOCK_RC_PORT}`);
      const match = url.pathname.match(/^\/v1\/subscribers\/([^/]+)$/);
      if (!match) {
        res.writeHead(404, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ error: 'not_found' }));
        return;
      }

      const uid = decodeURIComponent(match[1]);
      mockRcState.calls.push({ uid, method: req.method, path: url.pathname });

      const entry = mockRcState.byUid.get(uid);
      if (!entry) {
        res.writeHead(404, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ message: 'Subscriber not found' }));
        return;
      }

      res.writeHead(200, { 'Content-Type': 'application/json' });
      res.end(JSON.stringify(entry));
    });

    server.on('error', reject);
    server.listen(MOCK_RC_PORT, '127.0.0.1', () => resolve(server));
  });
}

function makeRcSubscriberPayload({ active = true, sandbox = false, productId = 'ev_pro_yearly' } = {}) {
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

// ── Auth, Firestore REST, Storage REST & Rules Helpers ────────────────────────

let userSeq = 0;
async function createTestUser(label) {
  userSeq++;
  const email = `${label}-${userSeq}-${Date.now()}@example.test`;
  const password = 'Password123!';
  const res = await fetch(
    `http://${AUTH_HOST}/identitytoolkit.googleapis.com/v1/accounts:signUp?key=demo-key`,
    {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ email, password, returnSecureToken: true }),
    }
  );
  const body = await res.json();
  assert.equal(res.status, 200, `Auth signUp failed for ${label}: ${JSON.stringify(body)}`);
  return {
    uid: body.localId,
    idToken: body.idToken,
    email,
  };
}

function toFsValue(val) {
  if (val === null || val === undefined) return { nullValue: null };
  if (typeof val === 'boolean') return { booleanValue: val };
  if (typeof val === 'number') {
    return Number.isInteger(val) ? { integerValue: String(val) } : { doubleValue: val };
  }
  if (typeof val === 'string') return { stringValue: val };
  if (val instanceof Date) return { timestampValue: val.toISOString() };
  if (Array.isArray(val)) {
    return { arrayValue: { values: val.map((item) => toFsValue(item)) } };
  }
  if (typeof val === 'object') {
    return { mapValue: { fields: toFsFields(val) } };
  }
  throw new Error(`Unsupported value type: ${typeof val}`);
}

function toFsFields(obj) {
  const fields = {};
  for (const [k, v] of Object.entries(obj)) {
    fields[k] = toFsValue(v);
  }
  return fields;
}

function docResourceName(docPath) {
  return `projects/${PROJECT_ID}/databases/(default)/documents/${docPath}`;
}

async function fsRest(method, relativePath, { idToken = null, body = null } = {}) {
  const headers = {};
  if (idToken) headers.Authorization = `Bearer ${idToken}`;
  if (body !== null) headers['Content-Type'] = 'application/json';

  const url = `http://${FIRESTORE_HOST}/v1/projects/${PROJECT_ID}/databases/(default)/documents${relativePath}`;
  const res = await fetch(url, {
    method,
    headers,
    body: body !== null ? JSON.stringify(body) : undefined,
  });
  const text = await res.text();
  let json = null;
  try {
    json = text ? JSON.parse(text) : null;
  } catch (_) {}
  return { status: res.status, json, text };
}

async function fsCreateDoc(collectionPath, docId, data, idToken) {
  return fsRest('POST', `/${collectionPath}?documentId=${encodeURIComponent(docId)}`, {
    idToken,
    body: { fields: toFsFields(data) },
  });
}

async function fsGetDoc(docPath, idToken) {
  return fsRest('GET', `/${docPath}`, { idToken });
}

async function fsListCollection(collectionPath, idToken) {
  return fsRest('GET', `/${collectionPath}`, { idToken });
}

async function fsPatchDoc(docPath, data, idToken, updateFields = Object.keys(data)) {
  const params = updateFields.map((f) => `updateMask.fieldPaths=${encodeURIComponent(f)}`).join('&');
  const query = params ? `?${params}` : '';
  return fsRest('PATCH', `/${docPath}${query}`, {
    idToken,
    body: { fields: toFsFields(data) },
  });
}

async function fsDeleteDoc(docPath, idToken) {
  return fsRest('DELETE', `/${docPath}`, { idToken });
}

async function fsCommit(writes, idToken) {
  return fsRest('POST', ':commit', {
    idToken,
    body: { writes },
  });
}

function assertDenied(res, context) {
  assert.equal(
    res.status,
    403,
    `Expected 403 PERMISSION_DENIED for ${context}, got ${res.status}: ${res.text}`
  );
}

function assertAllowed(res, context) {
  assert.ok(
    res.status >= 200 && res.status < 300,
    `Expected 2xx for ${context}, got ${res.status}: ${res.text}`
  );
}

async function setFirestoreRules(rulesPath) {
  const content = fs.readFileSync(rulesPath, 'utf8');
  const url = `http://${FIRESTORE_HOST}/emulator/v1/projects/${PROJECT_ID}:securityRules`;
  const res = await fetch(url, {
    method: 'PUT',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({
      rules: {
        files: [{ name: 'firestore.rules', content }],
      },
    }),
  });
  const text = await res.text();
  assert.equal(res.status, 200, `Failed to load rules from ${rulesPath}: ${res.status} ${text}`);
}

async function storageUpload(objectPath, bytes, contentType, idToken) {
  const headers = { 'Content-Type': contentType };
  if (idToken) headers.Authorization = `Firebase ${idToken}`;
  const url = `http://${STORAGE_HOST}/v0/b/${BUCKET_NAME}/o?name=${encodeURIComponent(objectPath)}`;
  const res = await fetch(url, { method: 'POST', headers, body: bytes });
  const text = await res.text();
  return { status: res.status, text };
}

async function storageRead(objectPath, idToken) {
  const headers = {};
  if (idToken) headers.Authorization = `Firebase ${idToken}`;
  const url = `http://${STORAGE_HOST}/v0/b/${BUCKET_NAME}/o/${encodeURIComponent(objectPath)}?alt=media`;
  const res = await fetch(url, { method: 'GET', headers });
  const text = await res.text();
  return { status: res.status, text };
}

async function storageDelete(objectPath, idToken) {
  const headers = {};
  if (idToken) headers.Authorization = `Firebase ${idToken}`;
  const url = `http://${STORAGE_HOST}/v0/b/${BUCKET_NAME}/o/${encodeURIComponent(objectPath)}`;
  const res = await fetch(url, { method: 'DELETE', headers });
  const text = await res.text();
  return { status: res.status, text };
}

async function waitForCondition(fn, description, timeoutMs = 12000) {
  const deadline = Date.now() + timeoutMs;
  let lastVal;
  while (Date.now() < deadline) {
    lastVal = await fn();
    if (lastVal) return lastVal;
    await new Promise((r) => setTimeout(r, 150));
  }
  assert.fail(`Timed out waiting for: ${description} (last=${JSON.stringify(lastVal)})`);
}

async function callCallable(functionName, data, idToken) {
  const headers = { 'Content-Type': 'application/json' };
  if (idToken) headers.Authorization = `Bearer ${idToken}`;
  const res = await fetch(`${FUNCTIONS_BASE}/${functionName}`, {
    method: 'POST',
    headers,
    body: JSON.stringify({ data }),
  });
  const body = await res.json().catch(() => ({}));
  return { status: res.status, ok: res.ok, body };
}

async function createFamilyViaBatch({ familyId, familyName, owner }) {
  const now = new Date();
  const res = await fsCommit(
    [
      {
        update: {
          name: docResourceName(`families/${familyId}`),
          fields: toFsFields({
            familyId,
            familyName,
            name: familyName,
            memberUids: [owner.uid],
            memberIds: [owner.uid],
            createdBy: owner.uid,
            ownerId: owner.uid,
            createdAt: now,
          }),
        },
        currentDocument: { exists: false },
      },
      {
        update: {
          name: docResourceName(`users/${owner.uid}`),
          fields: toFsFields({
            uid: owner.uid,
            familyId,
            role: 'owner',
            updatedAt: now,
          }),
        },
        updateMask: { fieldPaths: ['uid', 'familyId', 'role', 'updatedAt'] },
      },
    ],
    owner.idToken
  );
  return res;
}

async function joinFamilyViaCallable({ owner, member, familyId }) {
  const genRes = await callCallable('generateFamilyInviteCode', { familyId }, owner.idToken);
  assert.equal(genRes.status, 200, `generateFamilyInviteCode failed: ${JSON.stringify(genRes.body)}`);
  const code = genRes.body.result.code;
  const redeemRes = await callCallable('redeemFamilyInviteCode', { code }, member.idToken);
  assert.equal(redeemRes.status, 200, `redeemFamilyInviteCode failed: ${JSON.stringify(redeemRes.body)}`);
  return code;
}

// ── Test Suite Lifecycle ──────────────────────────────────────────────────────

let rcServer;

test.before(async () => {
  rcServer = await startMockRevenueCatServer();
  await setFirestoreRules(STRICT_RULES_PATH);
});

test.after(async () => {
  await setFirestoreRules(STRICT_RULES_PATH).catch(() => {});
  if (rcServer) {
    await new Promise((resolve) => rcServer.close(resolve));
  }
});

// ── 1. Strict Rules: Family Creation, Invites, Membership, Ownership, Premium ─

test('strict rules: family creation validates ownership, blocks client invite/billing writes, and locks familyInvites', async () => {
  const owner = await createTestUser('strict-owner');
  const other = await createTestUser('strict-other');

  assertAllowed(
    await fsCreateDoc('users', owner.uid, { uid: owner.uid, name: 'Owner', familyId: null, role: 'member' }, owner.idToken),
    'owner creates own profile'
  );
  assertAllowed(
    await fsCreateDoc('users', other.uid, { uid: other.uid, name: 'Other', familyId: null, role: 'member' }, other.idToken),
    'other creates own profile'
  );

  // Client-supplied inviteCode or activeInviteCode MUST be rejected under strict rules
  assertDenied(
    await fsCreateDoc(
      'families',
      'fam-client-invite',
      {
        familyId: 'fam-client-invite',
        familyName: 'ClientInvite',
        inviteCode: 'AB12CD34EF',
        memberUids: [owner.uid],
        memberIds: [owner.uid],
        createdBy: owner.uid,
        ownerId: owner.uid,
      },
      owner.idToken
    ),
    'strict createFamily with client inviteCode'
  );
  assertDenied(
    await fsCreateDoc(
      'families',
      'fam-active-invite',
      {
        familyId: 'fam-active-invite',
        familyName: 'ActiveInvite',
        activeInviteCode: 'AB12CD34EF',
        activeInviteExpiresAtMs: Date.now() + 900000,
        memberUids: [owner.uid],
        memberIds: [owner.uid],
        createdBy: owner.uid,
        ownerId: owner.uid,
      },
      owner.idToken
    ),
    'strict createFamily with activeInviteCode'
  );

  // Mismatched ownerId or extra members MUST be rejected
  assertDenied(
    await fsCreateDoc(
      'families',
      'fam-bad-members',
      {
        familyId: 'fam-bad-members',
        familyName: 'Bad',
        memberUids: [owner.uid, other.uid],
        memberIds: [owner.uid, other.uid],
        createdBy: owner.uid,
        ownerId: owner.uid,
      },
      owner.idToken
    ),
    'createFamily with extra memberUids'
  );

  assertDenied(
    await fsCreateDoc(
      'families',
      'fam-bad-billing',
      {
        familyId: 'fam-bad-billing',
        familyName: 'Paid',
        memberUids: [owner.uid],
        memberIds: [owner.uid],
        createdBy: owner.uid,
        ownerId: owner.uid,
        isAdFree: true,
      },
      owner.idToken
    ),
    'createFamily with protected isAdFree'
  );

  // Client familyInvites create & inviteRateLimits writes MUST be rejected
  assertDenied(
    await fsCreateDoc(
      'familyInvites',
      'SHORT12345',
      { familyId: 'fam-nonexistent', ownerId: owner.uid, createdAt: new Date() },
      owner.idToken
    ),
    'client create familyInvites'
  );
  assertDenied(
    await fsCreateDoc('inviteRateLimits', `redeem_${owner.uid}`, { timestamps: [] }, owner.idToken),
    'client create inviteRateLimits'
  );

  // Valid family creation without client inviteCode succeeds
  assertAllowed(
    await createFamilyViaBatch({
      familyId: 'fam-strict-1',
      familyName: 'Yilmaz Ailesi',
      owner,
    }),
    'valid strict createFamily batch'
  );
});

test('strict rules: blocks direct client family join, blocks familyInvites client reads, and enforces callable join isolation', async () => {
  const owner = await createTestUser('inv-owner');
  const member = await createTestUser('inv-member');
  const outsider = await createTestUser('inv-outsider');

  for (const u of [owner, member, outsider]) {
    assertAllowed(
      await fsCreateDoc('users', u.uid, { uid: u.uid, name: u.email, familyId: null, role: 'member' }, u.idToken),
      `create profile ${u.uid}`
    );
  }

  const familyId = 'fam-strict-join';
  assertAllowed(
    await createFamilyViaBatch({ familyId, familyName: 'Evim', owner }),
    'create family for invite tests'
  );

  // Seeded or generated familyInvites doc is strictly non-readable/non-writable from clients
  await adminDb.collection('familyInvites').doc('SEEDEDCODE').set({
    code: 'SEEDEDCODE',
    familyId,
    ownerId: owner.uid,
    status: 'active',
    expiresAtMs: Date.now() + 900000,
  });
  assertDenied(await fsGetDoc('familyInvites/SEEDEDCODE', null), 'unauth get invite');
  assertDenied(await fsGetDoc('familyInvites/SEEDEDCODE', member.idToken), 'signed-in get invite denied');
  assertDenied(await fsListCollection('familyInvites', member.idToken), 'list familyInvites');

  // Direct client-side join (even when knowing an active code!) MUST be denied
  assertDenied(
    await fsCommit(
      [
        {
          update: {
            name: docResourceName(`families/${familyId}`),
            fields: toFsFields({
              memberUids: [owner.uid, member.uid],
              memberIds: [owner.uid, member.uid],
              updatedAt: new Date(),
            }),
          },
          updateMask: { fieldPaths: ['memberUids', 'memberIds', 'updatedAt'] },
        },
        {
          update: {
            name: docResourceName(`users/${member.uid}`),
            fields: toFsFields({
              uid: member.uid,
              familyId,
              role: 'member',
              updatedAt: new Date(),
            }),
          },
          updateMask: { fieldPaths: ['uid', 'familyId', 'role', 'updatedAt'] },
        },
      ],
      member.idToken
    ),
    'direct client self-join blocked by strict rules'
  );

  assertDenied(
    await fsPatchDoc(`users/${outsider.uid}`, { familyId }, outsider.idToken, ['familyId']),
    'outsider setting familyId without being in family'
  );

  // Server callable join succeeds
  await joinFamilyViaCallable({ owner, member, familyId });

  // Membership permissions & isolation
  assertAllowed(await fsGetDoc(`families/${familyId}`, member.idToken), 'member reads family');
  assertAllowed(await fsGetDoc(`users/${owner.uid}`, member.idToken), 'co-member reads owner profile');
  assertAllowed(
    await fsCreateDoc(`families/${familyId}/vault`, 'v1', { title: 'Tapu' }, member.idToken),
    'member writes family vault subcollection'
  );
  assertAllowed(await fsGetDoc(`families/${familyId}/vault/v1`, owner.idToken), 'owner reads vault subcollection');

  assertDenied(await fsGetDoc(`families/${familyId}`, outsider.idToken), 'outsider reads family');
  assertDenied(await fsGetDoc(`users/${owner.uid}`, outsider.idToken), 'outsider reads owner profile');
  assertDenied(await fsGetDoc(`families/${familyId}/vault/v1`, outsider.idToken), 'outsider reads vault');
  assertDenied(
    await fsCreateDoc(`families/${familyId}/finances`, 'f1', { amount: 100 }, outsider.idToken),
    'outsider writes finances'
  );

  // Non-owner cannot rename or delete family, but CAN leave voluntarily
  assertDenied(
    await fsPatchDoc(`families/${familyId}`, { familyName: 'Hacked', name: 'Hacked', updatedAt: new Date() }, member.idToken),
    'non-owner renames family'
  );
  assertDenied(await fsDeleteDoc(`families/${familyId}`, member.idToken), 'non-owner deletes family');

  assertAllowed(
    await fsCommit(
      [
        {
          update: {
            name: docResourceName(`families/${familyId}`),
            fields: toFsFields({
              memberUids: [owner.uid],
              memberIds: [owner.uid],
              updatedAt: new Date(),
            }),
          },
          updateMask: { fieldPaths: ['memberUids', 'memberIds', 'updatedAt'] },
        },
        {
          update: {
            name: docResourceName(`users/${member.uid}`),
            fields: toFsFields({
              familyId: null,
              role: 'member',
              updatedAt: new Date(),
            }),
          },
          updateMask: { fieldPaths: ['familyId', 'role', 'updatedAt'] },
        },
      ],
      member.idToken
    ),
    'non-owner leaves family voluntarily'
  );

  // Re-join via callable and test owner rename + owner removing member
  await joinFamilyViaCallable({ owner, member, familyId });

  assertAllowed(
    await fsPatchDoc(`families/${familyId}`, { familyName: 'Yeni Ev', name: 'Yeni Ev', updatedAt: new Date() }, owner.idToken),
    'owner renames family'
  );

  assertAllowed(
    await fsCommit(
      [
        {
          update: {
            name: docResourceName(`families/${familyId}`),
            fields: toFsFields({
              memberUids: [owner.uid],
              memberIds: [owner.uid],
              updatedAt: new Date(),
            }),
          },
          updateMask: { fieldPaths: ['memberUids', 'memberIds', 'updatedAt'] },
        },
        {
          update: {
            name: docResourceName(`users/${member.uid}`),
            fields: toFsFields({ familyId: null, role: 'member', updatedAt: new Date() }),
          },
          updateMask: { fieldPaths: ['familyId', 'role', 'updatedAt'] },
        },
      ],
      owner.idToken
    ),
    'owner removes member'
  );
  assertDenied(await fsGetDoc(`families/${familyId}/vault/v1`, member.idToken), 'removed member blocked from vault');
});

test('strict rules: ownership transfer succeeds only for owner transferring to remaining member', async () => {
  const owner = await createTestUser('xfer-owner');
  const member = await createTestUser('xfer-member');
  const outsider = await createTestUser('xfer-outsider');

  for (const u of [owner, member, outsider]) {
    assertAllowed(
      await fsCreateDoc('users', u.uid, { uid: u.uid, familyId: null, role: 'member' }, u.idToken),
      `create user ${u.uid}`
    );
  }

  const familyId = 'fam-xfer-1';
  assertAllowed(await createFamilyViaBatch({ familyId, familyName: 'Xfer', owner }), 'create xfer family');
  await joinFamilyViaCallable({ owner, member, familyId });

  // Non-owner cannot transfer ownership
  assertDenied(
    await fsPatchDoc(
      `families/${familyId}`,
      {
        ownerId: member.uid,
        createdBy: member.uid,
        memberUids: [member.uid],
        memberIds: [member.uid],
        updatedAt: new Date(),
      },
      member.idToken
    ),
    'non-owner attempting ownership transfer'
  );

  // Owner cannot transfer ownership to outsider
  assertDenied(
    await fsPatchDoc(
      `families/${familyId}`,
      {
        ownerId: outsider.uid,
        createdBy: outsider.uid,
        memberUids: [member.uid],
        memberIds: [member.uid],
        updatedAt: new Date(),
      },
      owner.idToken
    ),
    'owner transferring to outsider'
  );

  // Owner transfers ownership to remaining member atomically
  assertAllowed(
    await fsPatchDoc(
      `families/${familyId}`,
      {
        ownerId: member.uid,
        createdBy: member.uid,
        memberUids: [member.uid],
        memberIds: [member.uid],
        updatedAt: new Date(),
      },
      owner.idToken,
      ['ownerId', 'createdBy', 'memberUids', 'memberIds', 'updatedAt']
    ),
    'valid atomic ownership transfer'
  );

  // New owner can delete family; former owner is locked out
  assertDenied(await fsGetDoc(`families/${familyId}`, owner.idToken), 'former owner blocked after transfer');
  assertAllowed(await fsDeleteDoc(`families/${familyId}`, member.idToken), 'new owner deletes family');
});

test('strict rules: blocks all protected billing writes and restricts server-only collections', async () => {
  const owner = await createTestUser('prem-owner');
  const outsider = await createTestUser('prem-outsider');

  // User creation with protected billing fields must fail
  for (const field of ['isAdFree', 'isPremium', 'legacyAdFree', 'subscriptionActive']) {
    assertDenied(
      await fsCreateDoc('users', owner.uid, { uid: owner.uid, [field]: true }, owner.idToken),
      `user create with ${field}`
    );
  }
  assertAllowed(
    await fsCreateDoc('users', owner.uid, { uid: owner.uid, familyId: null, role: 'member' }, owner.idToken),
    'clean user create'
  );

  // User update touching protected billing fields must fail
  for (const field of [
    'isAdFree',
    'isPremium',
    'legacyAdFree',
    'premiumPurchasedAt',
    'subscriptionActive',
    'subscriptionExpiresAt',
    'lastRcEventTs',
    'activeSubscriberUids',
  ]) {
    assertDenied(
      await fsPatchDoc(`users/${owner.uid}`, { [field]: field.endsWith('Uids') ? [owner.uid] : true }, owner.idToken, [field]),
      `user update ${field}`
    );
  }

  const familyId = 'fam-prem-1';
  assertAllowed(
    await createFamilyViaBatch({ familyId, familyName: 'Prem', owner }),
    'create family for premium tests'
  );

  // Family update touching protected billing fields must fail
  for (const field of ['isAdFree', 'isPremium', 'legacyAdFree', 'subscriptionActive', 'activeSubscriberUids']) {
    assertDenied(
      await fsPatchDoc(`families/${familyId}`, { [field]: field.endsWith('Uids') ? [owner.uid] : true }, owner.idToken, [field]),
      `family update ${field}`
    );
  }

  // Seed familyEntitlements + server-only docs via admin SDK
  await adminDb.collection('familyEntitlements').doc(familyId).set({
    familyId,
    isAdFree: true,
    verifiedAdFree: true,
    legacyCompatibilityAdFree: false,
    activeSubscriberUids: [owner.uid],
    maxExpiresAtMs: null,
    memberCount: 1,
    updatedAtMs: Date.now(),
  });
  await adminDb.collection('subscriptionStates').doc(`production_${owner.uid}`).set({ uid: owner.uid, isActive: true });
  await adminDb.collection('revenueCatWebhookEvents').doc('evt-seed').set({ eventId: 'evt-seed' });
  await adminDb.collection('accountDeletionJobs').doc(owner.uid).set({ uid: owner.uid, status: 'in_progress' });

  // familyEntitlements: member GET allowed; member LIST, outsider GET, client writes denied
  assertAllowed(await fsGetDoc(`familyEntitlements/${familyId}`, owner.idToken), 'member get familyEntitlements');
  assertDenied(await fsListCollection('familyEntitlements', owner.idToken), 'member list familyEntitlements');
  assertDenied(await fsGetDoc(`familyEntitlements/${familyId}`, outsider.idToken), 'outsider get familyEntitlements');
  assertDenied(
    await fsPatchDoc(`familyEntitlements/${familyId}`, { isAdFree: false }, owner.idToken, ['isAdFree']),
    'member write familyEntitlements'
  );

  // Server-only collections: all client reads & writes denied
  assertDenied(await fsGetDoc(`subscriptionStates/production_${owner.uid}`, owner.idToken), 'client read subscriptionStates');
  assertDenied(
    await fsCreateDoc('subscriptionStates', 'production_fake', { isActive: true }, owner.idToken),
    'client write subscriptionStates'
  );
  assertDenied(await fsGetDoc('revenueCatWebhookEvents/evt-seed', owner.idToken), 'client read webhook events');
  assertDenied(
    await fsCreateDoc('revenueCatWebhookEvents', 'evt-fake', { eventId: 'evt-fake' }, owner.idToken),
    'client write webhook events'
  );
  assertDenied(await fsGetDoc(`accountDeletionJobs/${owner.uid}`, owner.idToken), 'client read deletion job');
  assertDenied(
    await fsCreateDoc('accountDeletionJobs', owner.uid, { status: 'completed' }, owner.idToken),
    'client write deletion job'
  );
});

// ── 2. Storage Rules Isolation ────────────────────────────────────────────────

test('storage rules: isolates users and families paths, enforces image type and 10MB limit', async () => {
  const owner = await createTestUser('st-owner');
  const member = await createTestUser('st-member');
  const outsider = await createTestUser('st-outsider');

  for (const u of [owner, member, outsider]) {
    assertAllowed(
      await fsCreateDoc('users', u.uid, { uid: u.uid, familyId: null, role: 'member' }, u.idToken),
      `create profile ${u.uid}`
    );
  }

  const familyId = 'fam-storage-1';
  assertAllowed(
    await createFamilyViaBatch({ familyId, familyName: 'StorageFam', owner }),
    'create family for storage tests'
  );
  await joinFamilyViaCallable({ owner, member, familyId });

  const imgBytes = Buffer.from([0xff, 0xd8, 0xff, 0xe0, 0x00, 0x10]);
  const pdfBytes = Buffer.from('%PDF-1.4\nhello');
  const userAvatar = `users/${owner.uid}/avatar.jpg`;
  const familyDoc = `families/${familyId}/vault/doc.pdf`;

  // Users path: owner and co-family member allowed; outsider and unauth denied
  assertAllowed(await storageUpload(userAvatar, imgBytes, 'image/jpeg', owner.idToken), 'owner uploads avatar image');
  assertDenied(
    await storageUpload(`users/${owner.uid}/bad.pdf`, pdfBytes, 'application/pdf', owner.idToken),
    'owner uploads non-image to users/'
  );
  assertDenied(await storageUpload(userAvatar, imgBytes, 'image/jpeg', outsider.idToken), 'outsider overwrites avatar');
  assertAllowed(await storageRead(userAvatar, owner.idToken), 'owner reads avatar');
  assertAllowed(await storageRead(userAvatar, member.idToken), 'co-family member reads avatar');
  assertDenied(await storageRead(userAvatar, outsider.idToken), 'outsider blocked from other user avatar');
  assertDenied(await storageRead(userAvatar, null), 'unauth user reads avatar');
  assertDenied(await storageDelete(userAvatar, outsider.idToken), 'outsider deletes avatar');
  assertAllowed(await storageDelete(userAvatar, owner.idToken), 'owner deletes avatar');

  // Families path
  assertAllowed(await storageUpload(familyDoc, pdfBytes, 'application/pdf', member.idToken), 'member uploads family doc');
  assertAllowed(await storageRead(familyDoc, owner.idToken), 'owner reads family doc');
  assertDenied(await storageUpload(familyDoc, pdfBytes, 'application/pdf', outsider.idToken), 'outsider uploads family doc');
  assertDenied(await storageRead(familyDoc, outsider.idToken), 'outsider reads family doc');
  assertDenied(await storageRead(familyDoc, null), 'unauth reads family doc');
  assertDenied(await storageDelete(familyDoc, outsider.idToken), 'outsider deletes family doc');

  // >= 10MB upload denied
  const tenMb = Buffer.alloc(10 * 1024 * 1024, 1);
  assertDenied(
    await storageUpload(`families/${familyId}/vault/huge.pdf`, tenMb, 'application/pdf', owner.idToken),
    '10MB upload exceeds <10MB rule'
  );

  // Removed member loses Storage access immediately
  assertAllowed(
    await fsCommit(
      [
        {
          update: {
            name: docResourceName(`families/${familyId}`),
            fields: toFsFields({ memberUids: [owner.uid], memberIds: [owner.uid], updatedAt: new Date() }),
          },
          updateMask: { fieldPaths: ['memberUids', 'memberIds', 'updatedAt'] },
        },
        {
          update: {
            name: docResourceName(`users/${member.uid}`),
            fields: toFsFields({ familyId: null, role: 'member', updatedAt: new Date() }),
          },
          updateMask: { fieldPaths: ['familyId', 'role', 'updatedAt'] },
        },
      ],
      owner.idToken
    ),
    'owner removes member for storage isolation check'
  );
  assertDenied(await storageRead(familyDoc, member.idToken), 'removed member reads family doc');
  assertDenied(
    await storageUpload(`families/${familyId}/vault/ex.pdf`, pdfBytes, 'application/pdf', member.idToken),
    'removed member uploads family doc'
  );
  assertAllowed(await storageDelete(familyDoc, owner.idToken), 'owner deletes family doc');
});

// ── 3. Cloud Functions Integration (Webhook + Entitlement Sync + Deletion) ───

test('functions: RevenueCat webhook uses dummy secrets + mock API and drives Firestore entitlement triggers', async () => {
  const owner = await createTestUser('fn-rc-owner');
  const member = await createTestUser('fn-rc-member');
  const familyId = 'fam-fn-rc-1';

  await adminDb.collection('families').doc(familyId).set({
    familyId,
    familyName: 'Webhook Family',
    ownerId: owner.uid,
    createdBy: owner.uid,
    inviteCode: 'RCWEBHOOK1',
    memberUids: [owner.uid, member.uid],
    memberIds: [owner.uid, member.uid],
  });

  // Unauthorized webhook call -> 401
  const unauthRes = await fetch(`${FUNCTIONS_BASE}/revenueCatWebhook`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', Authorization: 'Bearer wrong-secret' },
    body: JSON.stringify({ event: {} }),
  });
  assert.equal(unauthRes.status, 401);

  // Production purchase -> hits mock RC server -> triggers onSubscriptionStateWritten -> familyEntitlements isAdFree=true
  mockRcState.calls.length = 0;
  mockRcState.byUid.set(owner.uid, makeRcSubscriberPayload({ active: true, sandbox: false }));

  const purchaseRes = await fetch(`${FUNCTIONS_BASE}/revenueCatWebhook`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', Authorization: `Bearer ${WEBHOOK_SECRET}` },
    body: JSON.stringify({
      event: {
        id: 'evt-emu-prod-1',
        type: 'INITIAL_PURCHASE',
        environment: 'PRODUCTION',
        event_timestamp_ms: 1000,
        app_user_id: owner.uid,
      },
    }),
  });
  const purchaseBody = await purchaseRes.json();
  assert.equal(purchaseRes.status, 200, `Unexpected webhook response: ${JSON.stringify(purchaseBody)}`);
  assert.equal(purchaseBody.status, 'processed');
  assert.equal(mockRcState.calls.some((c) => c.uid === owner.uid), true, 'Mock RevenueCat server must receive request');

  const activeEnt = await waitForCondition(async () => {
    const snap = await adminDb.collection('familyEntitlements').doc(familyId).get();
    if (!snap.exists) return null;
    const data = snap.data();
    return data && data.isAdFree === true ? data : null;
  }, 'familyEntitlements.isAdFree === true after PRODUCTION purchase');
  assert.equal(activeEnt.verifiedAdFree, true);
  assert.deepEqual(activeEnt.activeSubscriberUids, [owner.uid]);

  // Duplicate event is ignored
  const dupRes = await fetch(`${FUNCTIONS_BASE}/revenueCatWebhook`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', Authorization: `Bearer ${WEBHOOK_SECRET}` },
    body: JSON.stringify({
      event: {
        id: 'evt-emu-prod-1',
        type: 'INITIAL_PURCHASE',
        environment: 'PRODUCTION',
        event_timestamp_ms: 1000,
        app_user_id: owner.uid,
      },
    }),
  });
  assert.equal((await dupRes.json()).status, 'duplicate');

  // Expiration -> entitlement reverts to false
  mockRcState.byUid.set(owner.uid, makeRcSubscriberPayload({ active: false, sandbox: false }));
  const expRes = await fetch(`${FUNCTIONS_BASE}/revenueCatWebhook`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', Authorization: `Bearer ${WEBHOOK_SECRET}` },
    body: JSON.stringify({
      event: {
        id: 'evt-emu-prod-2',
        type: 'EXPIRATION',
        environment: 'PRODUCTION',
        event_timestamp_ms: 2000,
        app_user_id: owner.uid,
      },
    }),
  });
  assert.equal(expRes.status, 200);

  await waitForCondition(async () => {
    const snap = await adminDb.collection('familyEntitlements').doc(familyId).get();
    const data = snap.exists ? snap.data() : null;
    return data && data.isAdFree === false ? data : null;
  }, 'familyEntitlements.isAdFree === false after EXPIRATION');

  // Sandbox purchase on member must NOT activate family entitlement
  mockRcState.byUid.set(member.uid, makeRcSubscriberPayload({ active: true, sandbox: true }));
  const sbRes = await fetch(`${FUNCTIONS_BASE}/revenueCatWebhook`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', Authorization: `Bearer ${WEBHOOK_SECRET}` },
    body: JSON.stringify({
      event: {
        id: 'evt-emu-sb-1',
        type: 'INITIAL_PURCHASE',
        environment: 'SANDBOX',
        event_timestamp_ms: 3000,
        app_user_id: member.uid,
      },
    }),
  });
  assert.equal(sbRes.status, 200);
  const sbSnap = await adminDb.collection('subscriptionStates').doc(`sandbox_${member.uid}`).get();
  assert.equal(sbSnap.exists, true);
  assert.equal(sbSnap.data().isActive, true);
  const entAfterSandbox = (await adminDb.collection('familyEntitlements').doc(familyId).get()).data();
  assert.equal(entAfterSandbox.isAdFree, false);

  // Re-activate owner in production, then remove owner from family -> onFamilyMembershipWritten revokes entitlement
  mockRcState.byUid.set(owner.uid, makeRcSubscriberPayload({ active: true, sandbox: false }));
  await fetch(`${FUNCTIONS_BASE}/revenueCatWebhook`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', Authorization: `Bearer ${WEBHOOK_SECRET}` },
    body: JSON.stringify({
      event: {
        id: 'evt-emu-prod-3',
        type: 'RENEWAL',
        environment: 'PRODUCTION',
        event_timestamp_ms: 4000,
        app_user_id: owner.uid,
      },
    }),
  });
  await waitForCondition(async () => {
    const snap = await adminDb.collection('familyEntitlements').doc(familyId).get();
    return snap.exists && snap.data().isAdFree === true ? snap.data() : null;
  }, 're-activated familyEntitlements.isAdFree === true');

  await adminDb.collection('families').doc(familyId).update({
    memberUids: [member.uid],
    memberIds: [member.uid],
    ownerId: member.uid,
    createdBy: member.uid,
  });

  await waitForCondition(async () => {
    const snap = await adminDb.collection('familyEntitlements').doc(familyId).get();
    return snap.exists && snap.data().isAdFree === false ? snap.data() : null;
  }, 'onFamilyMembershipWritten revokes isAdFree after subscriber leaves');
});

test('functions: deleteUserAccount handles unauthenticated, sole-member cleanup, and multi-member ownership transfer', async () => {
  // 1. Unauthenticated callable rejected
  const unauthCall = await fetch(`${FUNCTIONS_BASE}/deleteUserAccount`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ data: {} }),
  });
  assert.equal(unauthCall.ok, false, 'Unauthenticated deleteUserAccount must fail');

  // 2. Sole-member deletion
  const sole = await createTestUser('del-sole');
  const soleFamId = 'fam-del-sole';
  const soleInvite = 'SOLECODE10';

  await adminDb.collection('users').doc(sole.uid).set({ uid: sole.uid, familyId: soleFamId, role: 'owner' });
  await adminDb.collection('families').doc(soleFamId).set({
    familyId: soleFamId,
    ownerId: sole.uid,
    createdBy: sole.uid,
    inviteCode: soleInvite,
    memberUids: [sole.uid],
    memberIds: [sole.uid],
  });
  await adminDb.collection('families').doc(soleFamId).collection('vault').doc('v1').set({ title: 'Secret' });
  await adminDb.collection('familyInvites').doc(soleInvite).set({ familyId: soleFamId, ownerId: sole.uid });
  await adminDb.collection('familyEntitlements').doc(soleFamId).set({ familyId: soleFamId, isAdFree: true });
  await adminDb.collection('subscriptionStates').doc(`production_${sole.uid}`).set({ uid: sole.uid, isActive: true });
  await adminBucket.file(`users/${sole.uid}/avatar.jpg`).save(Buffer.from('img'), { contentType: 'image/jpeg' });
  await adminBucket.file(`families/${soleFamId}/vault/doc.pdf`).save(Buffer.from('pdf'), { contentType: 'application/pdf' });

  const soleCall = await fetch(`${FUNCTIONS_BASE}/deleteUserAccount`, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      Authorization: `Bearer ${sole.idToken}`,
    },
    body: JSON.stringify({ data: {} }),
  });
  const soleBody = await soleCall.json();
  assert.equal(soleCall.status, 200, `Sole deletion failed: ${JSON.stringify(soleBody)}`);
  assert.equal(soleBody.result.status, 'completed');
  assert.deepEqual(soleBody.result.deletedFamilyIds, [soleFamId]);

  assert.equal((await adminDb.collection('users').doc(sole.uid).get()).exists, false);
  assert.equal((await adminDb.collection('families').doc(soleFamId).get()).exists, false);
  assert.equal((await adminDb.collection('families').doc(soleFamId).collection('vault').doc('v1').get()).exists, false);
  assert.equal((await adminDb.collection('familyInvites').doc(soleInvite).get()).exists, false);
  assert.equal((await adminDb.collection('familyEntitlements').doc(soleFamId).get()).exists, false);
  assert.equal((await adminDb.collection('subscriptionStates').doc(`production_${sole.uid}`).get()).exists, false);
  assert.equal((await adminBucket.file(`users/${sole.uid}/avatar.jpg`).exists())[0], false);
  assert.equal((await adminBucket.file(`families/${soleFamId}/vault/doc.pdf`).exists())[0], false);
  assert.equal((await adminDb.collection('accountDeletionJobs').doc(sole.uid).get()).data().status, 'completed');
  await assert.rejects(() => adminAuth.getUser(sole.uid), { code: 'auth/user-not-found' });

  // 3. Multi-member owner deletion
  const owner = await createTestUser('del-multi-owner');
  const member = await createTestUser('del-multi-member');
  const multiFamId = 'fam-del-multi';
  const multiInvite = 'MULTICODE1';

  await adminDb.collection('users').doc(owner.uid).set({ uid: owner.uid, familyId: multiFamId, role: 'owner' });
  await adminDb.collection('users').doc(member.uid).set({ uid: member.uid, familyId: multiFamId, role: 'member' });
  await adminDb.collection('families').doc(multiFamId).set({
    familyId: multiFamId,
    ownerId: owner.uid,
    createdBy: owner.uid,
    inviteCode: multiInvite,
    memberUids: [owner.uid, member.uid],
    memberIds: [owner.uid, member.uid],
  });
  await adminDb.collection('families').doc(multiFamId).collection('shoppingItems').doc('s1').set({ name: 'Bread' });
  await adminDb.collection('familyInvites').doc(multiInvite).set({ familyId: multiFamId, ownerId: owner.uid });
  await adminDb.collection('subscriptionStates').doc(`production_${owner.uid}`).set({
    uid: owner.uid,
    environment: 'PRODUCTION',
    isActive: true,
    expiresAtMs: Date.parse('2099-01-01T00:00:00Z'),
  });
  await adminDb.collection('familyEntitlements').doc(multiFamId).set({
    familyId: multiFamId,
    isAdFree: true,
    verifiedAdFree: true,
    activeSubscriberUids: [owner.uid],
  });
  await adminBucket.file(`users/${owner.uid}/avatar.jpg`).save(Buffer.from('img'), { contentType: 'image/jpeg' });
  await adminBucket.file(`families/${multiFamId}/vault/shared.pdf`).save(Buffer.from('pdf'), { contentType: 'application/pdf' });

  const multiCall = await fetch(`${FUNCTIONS_BASE}/deleteUserAccount`, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      Authorization: `Bearer ${owner.idToken}`,
    },
    body: JSON.stringify({ data: {} }),
  });
  const multiBody = await multiCall.json();
  assert.equal(multiCall.status, 200, `Multi-member deletion failed: ${JSON.stringify(multiBody)}`);
  assert.equal(multiBody.result.status, 'completed');
  assert.deepEqual(multiBody.result.updatedFamilyIds, [multiFamId]);

  const updatedFam = (await adminDb.collection('families').doc(multiFamId).get()).data();
  assert.equal(updatedFam.ownerId, member.uid);
  assert.equal(updatedFam.createdBy, member.uid);
  assert.deepEqual(updatedFam.memberUids, [member.uid]);
  assert.equal((await adminDb.collection('familyInvites').doc(multiInvite).get()).data().ownerId, member.uid);
  assert.equal((await adminDb.collection('families').doc(multiFamId).collection('shoppingItems').doc('s1').get()).exists, true);
  assert.equal((await adminBucket.file(`families/${multiFamId}/vault/shared.pdf`).exists())[0], true);
  assert.equal((await adminBucket.file(`users/${owner.uid}/avatar.jpg`).exists())[0], false);
  assert.equal((await adminDb.collection('familyEntitlements').doc(multiFamId).get()).data().isAdFree, false);
  await assert.rejects(() => adminAuth.getUser(owner.uid), { code: 'auth/user-not-found' });
  assert.equal((await adminAuth.getUser(member.uid)).uid, member.uid);
});

test('functions: dynamic family invites enforce owner generation, single-use, regeneration, concurrency, and preserve PRO family sharing', async () => {
  const owner = await createTestUser('dyn-owner');
  const joiner1 = await createTestUser('dyn-joiner1');
  const joiner2 = await createTestUser('dyn-joiner2');

  for (const u of [owner, joiner1, joiner2]) {
    assertAllowed(
      await fsCreateDoc('users', u.uid, { uid: u.uid, familyId: null, role: 'member' }, u.idToken),
      `create dyn user ${u.uid}`
    );
  }

  const familyId = 'fam-dyn-inv-1';
  assertAllowed(
    await createFamilyViaBatch({ familyId, familyName: 'Dyn Family', owner }),
    'create dyn family'
  );

  // Seed verified PRO subscription for owner
  await adminDb.collection('subscriptionStates').doc(`production_${owner.uid}`).set({
    uid: owner.uid,
    environment: 'PRODUCTION',
    isActive: true,
    expiresAtMs: Date.parse('2099-01-01T00:00:00Z'),
  });
  await adminDb.collection('familyEntitlements').doc(familyId).set({
    familyId,
    isAdFree: true,
    verifiedAdFree: true,
    activeSubscriberUids: [owner.uid],
  });

  // Non-owner cannot generate code
  const nonOwnerGen = await callCallable('generateFamilyInviteCode', { familyId }, joiner1.idToken);
  assert.equal(nonOwnerGen.ok, false);

  // Owner generates code1, then regenerates code2 -> code1 is revoked
  const gen1 = await callCallable('generateFamilyInviteCode', { familyId }, owner.idToken);
  assert.equal(gen1.status, 200);
  const code1 = gen1.body.result.code;
  assert.equal(code1.length, 10);

  const gen2 = await callCallable('generateFamilyInviteCode', { familyId }, owner.idToken);
  assert.equal(gen2.status, 200);
  const code2 = gen2.body.result.code;
  assert.notEqual(code2, code1);

  const revokedRedeem = await callCallable('redeemFamilyInviteCode', { code: code1 }, joiner1.idToken);
  assert.equal(revokedRedeem.ok, false);

  // Concurrent redemption of code2 -> strictly 1 succeeds, 1 fails
  const [r1, r2] = await Promise.all([
    callCallable('redeemFamilyInviteCode', { code: code2 }, joiner1.idToken),
    callCallable('redeemFamilyInviteCode', { code: code2 }, joiner2.idToken),
  ]);
  const winners = [r1, r2].filter((r) => r.status === 200);
  const losers = [r1, r2].filter((r) => r.status !== 200);
  assert.equal(winners.length, 1);
  assert.equal(losers.length, 1);

  // Reusing spent code fails
  const winnerUid = winners[0] === r1 ? joiner1.uid : joiner2.uid;
  const loserToken = winners[0] === r1 ? joiner2.idToken : joiner1.idToken;
  const reuseRes = await callCallable('redeemFamilyInviteCode', { code: code2 }, loserToken);
  assert.equal(reuseRes.ok, false);

  // Joined free member immediately sees verified PRO familyEntitlements
  const entAfterJoin = (await adminDb.collection('familyEntitlements').doc(familyId).get()).data();
  assert.equal(entAfterJoin.isAdFree, true);
  assert.equal(entAfterJoin.verifiedAdFree, true);

  // Owner generating a 3rd code and expiring it never removes existing members
  const gen3 = await callCallable('generateFamilyInviteCode', { familyId }, owner.idToken);
  assert.equal(gen3.status, 200);
  await adminDb.collection('familyInvites').doc(gen3.body.result.code).update({
    expiresAtMs: Date.now() - 1000,
  });
  const expiredRes = await callCallable(
    'redeemFamilyInviteCode',
    { code: gen3.body.result.code },
    winners[0] === r1 ? joiner2.idToken : joiner1.idToken
  );
  assert.equal(expiredRes.ok, false);

  const famAfter = (await adminDb.collection('families').doc(familyId).get()).data();
  assert.deepEqual(famAfter.memberUids.sort(), [owner.uid, winnerUid].sort());
});

// ── 4. Compatibility Rules (`firestore.rules.compat`) ────────────────────────

test('compat rules: preserves legacy optional inviteCode create field while blocking client PRO & direct self-join', async () => {
  await setFirestoreRules(COMPAT_RULES_PATH);
  try {
    const owner = await createTestUser('compat-owner');
    const member = await createTestUser('compat-member');
    const outsider = await createTestUser('compat-outsider');

    // Client-controlled billing flags blocked everywhere (including isAdFree/isPremium)
    for (const field of ['isAdFree', 'isPremium', 'legacyAdFree', 'subscriptionActive']) {
      assertDenied(
        await fsCreateDoc('users', owner.uid, { uid: owner.uid, [field]: true }, owner.idToken),
        `compat blocks ${field} on user create`
      );
    }
    assertAllowed(
      await fsCreateDoc('users', owner.uid, { uid: owner.uid, familyId: null, role: 'member' }, owner.idToken),
      'compat clean user create'
    );
    assertAllowed(
      await fsCreateDoc('users', member.uid, { uid: member.uid, familyId: null, role: 'member' }, member.idToken),
      'compat member user create'
    );

    // Legacy 6-char inviteCode string on family creation allowed; billing fields blocked
    const familyId = 'fam-compat-1';
    assertAllowed(
      await fsCreateDoc(
        'families',
        familyId,
        {
          familyId,
          familyName: 'Compat Family',
          inviteCode: 'AB12CD',
          memberUids: [owner.uid],
          memberIds: [owner.uid],
          createdBy: owner.uid,
          ownerId: owner.uid,
        },
        owner.idToken
      ),
      'compat allows 6-char inviteCode on family create'
    );

    // Direct PRO updates & direct self-join are blocked even in compat rules
    assertDenied(
      await fsPatchDoc(`families/${familyId}`, { isAdFree: true, isPremium: true, updatedAt: new Date() }, owner.idToken),
      'compat blocks client isAdFree/isPremium on family update'
    );
    assertDenied(
      await fsPatchDoc(
        `families/${familyId}`,
        { memberUids: [owner.uid, member.uid], memberIds: [owner.uid, member.uid], updatedAt: new Date() },
        member.idToken
      ),
      'compat blocks direct client self-join'
    );

    // Isolation, invite/rateLimit lock, and server-only collections still enforced
    assertDenied(await fsGetDoc(`families/${familyId}`, outsider.idToken), 'compat blocks outsider read family');
    assertDenied(await fsListCollection('familyInvites', member.idToken), 'compat blocks list familyInvites');
    assertDenied(await fsGetDoc('familyInvites/AB12CD', member.idToken), 'compat blocks get familyInvites');
    assertDenied(await fsListCollection('familyEntitlements', owner.idToken), 'compat blocks list familyEntitlements');
    assertDenied(
      await fsCreateDoc('subscriptionStates', 'production_x', { isActive: true }, owner.idToken),
      'compat blocks client write subscriptionStates'
    );
    assertDenied(
      await fsCreateDoc('accountDeletionJobs', owner.uid, { status: 'completed' }, owner.idToken),
      'compat blocks client write accountDeletionJobs'
    );
  } finally {
    await setFirestoreRules(STRICT_RULES_PATH);
  }
});
