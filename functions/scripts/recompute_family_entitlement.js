'use strict';

/**
 * Recomputes `familyEntitlements/{familyId}` on demand using verified
 * `subscriptionStates` (and optional administrator-authorized sandbox tester UIDs).
 *
 * Usage:
 *   node functions/scripts/recompute_family_entitlement.js --family-id=<FAMILY_ID> [--sandbox-test-uids=uid1,uid2]
 */

const { initializeApp } = require('firebase-admin/app');
const { getFirestore } = require('firebase-admin/firestore');
const {
  parseAllowedUidSet,
  recomputeFamilyEntitlement,
} = require('../src/family_entitlement_sync');

function parseCliArgs(argv) {
  let familyId = '';
  let sandboxTestUidsRaw = null;
  for (const arg of argv) {
    if (arg.startsWith('--family-id=')) {
      familyId = arg.slice('--family-id='.length).trim();
    } else if (arg.startsWith('--sandbox-test-uids=')) {
      sandboxTestUidsRaw = arg.slice('--sandbox-test-uids='.length);
    }
  }
  return { familyId, sandboxTestUidsRaw };
}

async function main() {
  const { familyId, sandboxTestUidsRaw } = parseCliArgs(process.argv.slice(2));
  if (!familyId) {
    console.error('Error: --family-id=<FAMILY_ID> is required.');
    process.exit(1);
  }

  const projectId =
    process.env.GOOGLE_CLOUD_PROJECT || process.env.GCLOUD_PROJECT || 'ev-asistani-1';
  const sandboxAllowedUids = parseAllowedUidSet(
    sandboxTestUidsRaw !== null ? sandboxTestUidsRaw : process.env.SANDBOX_TEST_UIDS || ''
  );

  initializeApp({ projectId });
  const db = getFirestore();

  const outcome = await recomputeFamilyEntitlement(db, familyId, {
    entitlementEnvironment: 'PRODUCTION',
    sandboxAllowedUids,
  });

  console.log(
    JSON.stringify(
      {
        projectId,
        familyId,
        authorizedSandboxUidsCount: sandboxAllowedUids.size,
        ...outcome,
      },
      null,
      2
    )
  );
}

if (require.main === module) {
  main().catch((err) => {
    console.error('Recomputation failed:', err);
    process.exit(1);
  });
}

module.exports = { parseCliArgs };
