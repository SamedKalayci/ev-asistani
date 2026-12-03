'use strict';

const { initializeApp } = require('firebase-admin/app');
const { getAuth } = require('firebase-admin/auth');
const { getFirestore } = require('firebase-admin/firestore');
const { getStorage } = require('firebase-admin/storage');
const { onCall, onRequest } = require('firebase-functions/v2/https');
const { onDocumentWritten } = require('firebase-functions/v2/firestore');
const { defineSecret } = require('firebase-functions/params');

const { createRevenueCatWebhookHandler } = require('./src/revenuecat_webhook');
const {
  createSubscriptionStateTriggerHandler,
  createFamilyMembershipTriggerHandler,
  createSyncSubscriptionEntitlementHandler,
} = require('./src/family_entitlement_sync');
const { createDeleteUserAccountHandler } = require('./src/account_deletion');

initializeApp();
const db = getFirestore();

const revenueCatWebhookSecret = defineSecret('REVENUECAT_WEBHOOK_SECRET');
const revenueCatApiKey = defineSecret('REVENUECAT_API_KEY');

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
  createSubscriptionStateTriggerHandler({ db })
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
