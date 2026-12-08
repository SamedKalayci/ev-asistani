'use strict';

const { initializeApp } = require('firebase-admin/app');
const { getAuth } = require('firebase-admin/auth');
const { getFirestore } = require('firebase-admin/firestore');
const { getStorage } = require('firebase-admin/storage');
const { onCall, onRequest } = require('firebase-functions/v2/https');
const { onDocumentWritten } = require('firebase-functions/v2/firestore');
const { defineSecret, defineString } = require('firebase-functions/params');

const { createRevenueCatWebhookHandler } = require('./src/revenuecat_webhook');
const {
  parseAllowedUidSet,
  resolveEntitlementEnvironment,
  createSubscriptionStateTriggerHandler,
  createFamilyMembershipTriggerHandler,
  createSyncSubscriptionEntitlementHandler,
} = require('./src/family_entitlement_sync');
const { createDeleteUserAccountHandler } = require('./src/account_deletion');
const {
  createGenerateFamilyInviteHandler,
  createRedeemFamilyInviteHandler,
} = require('./src/family_invites');

initializeApp();
const db = getFirestore();

const revenueCatWebhookSecret = defineSecret('REVENUECAT_WEBHOOK_SECRET');
const revenueCatApiKey = defineSecret('REVENUECAT_API_KEY');
const entitlementEnvironmentParam = defineString('ENTITLEMENT_ENVIRONMENT', {
  default: 'PRODUCTION',
});
const sandboxTestUidsParam = defineString('SANDBOX_TEST_UIDS', {
  default: '',
});

const getEntitlementEnvironment = () =>
  resolveEntitlementEnvironment({
    configuredEnvironment: entitlementEnvironmentParam.value(),
    projectId: process.env.GCLOUD_PROJECT || process.env.GCP_PROJECT || '',
  });

const getSandboxAllowedUids = () => parseAllowedUidSet(sandboxTestUidsParam.value());

exports.revenueCatWebhook = onRequest(
  {
    region: 'europe-west1',
    secrets: [revenueCatWebhookSecret, revenueCatApiKey],
  },
  createRevenueCatWebhookHandler({
    db,
    getWebhookSecret: () => revenueCatWebhookSecret.value(),
    getApiKey: () => revenueCatApiKey.value(),
  })
);

exports.onSubscriptionStateWritten = onDocumentWritten(
  {
    document: 'subscriptionStates/{docId}',
    region: 'europe-west1',
  },
  createSubscriptionStateTriggerHandler({
    db,
    getEntitlementEnvironment,
    getSandboxAllowedUids,
  })
);

exports.onFamilyMembershipWritten = onDocumentWritten(
  {
    document: 'families/{familyId}',
    region: 'europe-west1',
    secrets: [revenueCatApiKey],
  },
  createFamilyMembershipTriggerHandler({
    db,
    getApiKey: () => revenueCatApiKey.value(),
    getEntitlementEnvironment,
    getSandboxAllowedUids,
  })
);

exports.syncSubscriptionEntitlement = onCall(
  {
    region: 'europe-west1',
    secrets: [revenueCatApiKey],
  },
  createSyncSubscriptionEntitlementHandler({
    db,
    getApiKey: () => revenueCatApiKey.value(),
    getEntitlementEnvironment,
    getSandboxAllowedUids,
  })
);

exports.deleteUserAccount = onCall(
  {
    region: 'europe-west1',
  },
  createDeleteUserAccountHandler({
    db,
    auth: getAuth(),
    getBucket: () => getStorage().bucket(),
  })
);

exports.generateFamilyInviteCode = onCall(
  {
    region: 'europe-west1',
  },
  createGenerateFamilyInviteHandler({
    db,
  })
);

exports.redeemFamilyInviteCode = onCall(
  {
    region: 'europe-west1',
    secrets: [revenueCatApiKey],
  },
  createRedeemFamilyInviteHandler({
    db,
    getApiKey: () => revenueCatApiKey.value(),
    getEntitlementEnvironment,
  })
);
