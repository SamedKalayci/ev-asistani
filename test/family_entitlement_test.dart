import 'dart:async';

import 'package:ev_asistani/core/controllers/purchase_controller.dart';
import 'package:ev_asistani/core/providers/ad_provider.dart';
import 'package:ev_asistani/core/providers/purchase_provider.dart';
import 'package:ev_asistani/core/providers/user_provider.dart';
import 'package:ev_asistani/core/services/ad_service.dart';
import 'package:ev_asistani/core/services/purchase_service.dart';
import 'package:ev_asistani/features/premium/widgets/paywall_bottom_sheet.dart';
import 'package:ev_asistani/features/profile/providers/family_provider.dart';
import 'package:ev_asistani/features/profile/screens/profile_screen.dart';
import 'package:ev_asistani/l10n/app_localizations.dart';
import 'package:ev_asistani/shared/models/family_model.dart';
import 'package:ev_asistani/shared/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeFirebaseUser extends Fake implements User {
  _FakeFirebaseUser(this._uid, {this._isAnonymous = true});

  final String _uid;
  final bool _isAnonymous;

  @override
  String get uid => _uid;

  @override
  bool get isAnonymous => _isAnonymous;
}

class _FakeFirebaseAuth extends Fake implements FirebaseAuth {
  _FakeFirebaseAuth(this._user);

  final User? _user;

  @override
  User? get currentUser => _user;
}

class _FakeCustomerInfo extends Fake implements CustomerInfo {}

class _FakePurchaseService extends Fake implements PurchaseService {
  _FakePurchaseService({required this.active});

  bool active;

  @override
  Stream<CustomerInfo> get customerInfoStream => const Stream.empty();

  @override
  Future<bool> syncIdentity(String? uid) async => true;

  @override
  Future<bool> syncServerEntitlement() async => false;

  @override
  Future<CustomerInfo?> getCustomerInfo() async => null;

  @override
  bool hasActiveEntitlement(CustomerInfo? customerInfo) =>
      customerInfo != null && active;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    AdService.instance.resetForTesting();
  });

  group('isFamilyEntitlementActive', () {
    final now = DateTime.utc(2026, 12, 3, 12, 0);

    test('returns true for active lifetime or future expiry, false when inactive or expired', () {
      expect(isFamilyEntitlementActive({'isAdFree': true}, now: now), isTrue);
      expect(
        isFamilyEntitlementActive({'isAdFree': true, 'maxExpiresAtMs': null}, now: now),
        isTrue,
      );
      expect(
        isFamilyEntitlementActive({
          'isAdFree': true,
          'maxExpiresAtMs': now.add(const Duration(days: 1)).millisecondsSinceEpoch,
        }, now: now),
        isTrue,
      );
      expect(isFamilyEntitlementActive({'isAdFree': false}, now: now), isFalse);
      expect(
        isFamilyEntitlementActive({
          'isAdFree': true,
          'maxExpiresAtMs': now.millisecondsSinceEpoch,
        }, now: now),
        isFalse,
      );
      expect(
        isFamilyEntitlementActive({
          'isAdFree': true,
          'maxExpiresAtMs': now.subtract(const Duration(seconds: 1)).millisecondsSinceEpoch,
        }, now: now),
        isFalse,
      );
    });
  });

  group('resolveAdFreeState unit logic', () {
    final userB = _FakeFirebaseUser('userB', isAnonymous: true);
    final userBModel = UserModel(
      uid: 'userB',
      name: 'Guest B',
      email: '',
      familyId: 'fam-1',
    );
    final family = FamilyModel(
      familyId: 'fam-1',
      familyName: 'Test Family',
      inviteCode: 'TESTCODE10',
      memberUids: ['userA', 'userB'],
      createdBy: 'userA',
      isAdFree: false,
    );

    test('free guest User B inherits active family ad-free status', () {
      final res = resolveAdFreeState(
        authStateAsync: AsyncData(userB),
        userAsync: AsyncData(userBModel),
        familyAsync: AsyncData(family),
        entitlementAsync: const AsyncData(true),
        isIdentityReady: true,
        customerInfoAsync: const AsyncData(null),
        hasIndividualRc: false,
      );

      expect(res.isAdFree, isTrue);
      expect(res.isResolved, isTrue);
      expect(res.hasPersonalEntitlement, isFalse);
      expect(res.hasFamilyEntitlement, isTrue);
    });

    test('remains unresolved while auth, user, RC identity, or family entitlement loads', () {
      final resLoadingUser = resolveAdFreeState(
        authStateAsync: AsyncData(userB),
        userAsync: const AsyncLoading(),
        familyAsync: const AsyncData(null),
        entitlementAsync: const AsyncData(null),
        isIdentityReady: true,
        customerInfoAsync: const AsyncData(null),
        hasIndividualRc: false,
      );
      expect(resLoadingUser.isResolved, isFalse);
      expect(resLoadingUser.isAdFree, isFalse);

      final resLoadingEnt = resolveAdFreeState(
        authStateAsync: AsyncData(userB),
        userAsync: AsyncData(userBModel),
        familyAsync: AsyncData(family),
        entitlementAsync: const AsyncLoading(),
        isIdentityReady: true,
        customerInfoAsync: const AsyncData(null),
        hasIndividualRc: false,
      );
      expect(resLoadingEnt.isResolved, isFalse);
      expect(resLoadingEnt.isAdFree, isFalse);

      final resNotSynced = resolveAdFreeState(
        authStateAsync: AsyncData(userB),
        userAsync: AsyncData(userBModel),
        familyAsync: AsyncData(family),
        entitlementAsync: const AsyncData(true),
        isIdentityReady: false,
        customerInfoAsync: const AsyncData(null),
        hasIndividualRc: false,
      );
      expect(resNotSynced.isResolved, isFalse);
    });

    test('User A with personal RC entitlement retains ad-free regardless of family state', () {
      final userA = _FakeFirebaseUser('userA', isAnonymous: false);
      final userANoFamily = UserModel(
        uid: 'userA',
        name: 'User A',
        email: 'a@test.com',
        familyId: null,
      );

      final res = resolveAdFreeState(
        authStateAsync: AsyncData(userA),
        userAsync: AsyncData(userANoFamily),
        familyAsync: const AsyncData(null),
        entitlementAsync: const AsyncData(null),
        isIdentityReady: true,
        customerInfoAsync: AsyncData(_FakeCustomerInfo()),
        hasIndividualRc: true,
      );

      expect(res.isAdFree, isTrue);
      expect(res.isResolved, isTrue);
      expect(res.hasPersonalEntitlement, isTrue);
    });

    test('when family subscriber leaves or expires, User B returns to free state', () {
      final res = resolveAdFreeState(
        authStateAsync: AsyncData(userB),
        userAsync: AsyncData(userBModel),
        familyAsync: AsyncData(family.copyWith(isAdFree: true)),
        entitlementAsync: const AsyncData(false),
        isIdentityReady: true,
        customerInfoAsync: const AsyncData(null),
        hasIndividualRc: false,
        enableLegacyFallback: true,
      );

      expect(res.isAdFree, isFalse);
      expect(res.isResolved, isTrue);
      expect(res.hasFamilyEntitlement, isFalse);
    });
  });

  group('Riverpod provider & AdService integration', () {
    test('free guest joining PRO family updates isAdFreeProvider and AdService.isPremium, and revokes on expiry', () async {
      final userB = _FakeFirebaseUser('userB', isAnonymous: true);
      final userBModel = UserModel(
        uid: 'userB',
        name: 'Guest B',
        email: '',
        familyId: 'fam-1',
      );
      final family = FamilyModel(
        familyId: 'fam-1',
        familyName: 'Evim',
        inviteCode: 'EVIM123456',
        memberUids: ['userA', 'userB'],
        createdBy: 'userA',
        isAdFree: false,
      );

      final entitlementController = StreamController<bool?>();
      addTearDown(entitlementController.close);

      final container = ProviderContainer(
        overrides: [
          authStateProvider.overrideWith((ref) => Stream.value(userB)),
          userProvider.overrideWith((ref) => Stream.value(userBModel)),
          currentFamilyProvider.overrideWith((ref) => Stream.value(family)),
          familyEntitlementProvider.overrideWith((ref) => entitlementController.stream),
          purchaseServiceProvider.overrideWithValue(_FakePurchaseService(active: false)),
        ],
      );
      addTearDown(container.dispose);

      // Mount identity & entitlement listeners cleanly
      container.read(revenueCatIdentityReadyProvider);
      expect(container.read(isEntitlementResolvedProvider), isFalse);
      expect(container.read(isAdFreeProvider), isFalse);
      expect(AdService.instance.isPremiumResolved, isFalse);

      // Family entitlement becomes active
      entitlementController.add(true);
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(container.read(isEntitlementResolvedProvider), isTrue);
      expect(container.read(isAdFreeProvider), isTrue);
      expect(container.read(isPremiumProvider), isTrue);
      expect(container.read(isProUserProvider), isTrue);
      expect(AdService.instance.isPremiumResolved, isTrue);
      expect(AdService.instance.isPremium, isTrue);

      // Interstitial ads must be suppressed when AdService.isPremium == true
      await AdService.instance.showInterstitialAd();
      expect(AdService.instance.isPremium, isTrue);

      // Family entitlement expires or subscriber leaves
      entitlementController.add(false);
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(container.read(isEntitlementResolvedProvider), isTrue);
      expect(container.read(isAdFreeProvider), isFalse);
      expect(AdService.instance.isPremiumResolved, isTrue);
      expect(AdService.instance.isPremium, isFalse);
    });
  });

  group('UI visibility guards for Paywall & Profile', () {
    testWidgets('PaywallBottomSheet hides purchase CTA when family ad-free is active', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            isAdFreeProvider.overrideWithValue(true),
            offeringsProvider.overrideWith((ref) async => null),
          ],
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: Locale('tr'),
            home: Scaffold(body: PaywallBottomSheet()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.verified_rounded), findsOneWidget);
      expect(find.textContaining('Yıllık Plan'), findsNothing);
    });

    testWidgets('ProfileScreen hides PRO purchase card for family-covered user and shows for free user', (tester) async {
      final userB = _FakeFirebaseUser('userB', isAnonymous: false);
      final userBModel = UserModel(
        uid: 'userB',
        name: 'Guest B',
        email: 'b@test.com',
        familyId: 'fam-1',
      );
      final family = FamilyModel(
        familyId: 'fam-1',
        familyName: 'Evim',
        inviteCode: 'EVIM123456',
        memberUids: ['userA', 'userB'],
        createdBy: 'userA',
      );

      Widget buildProfile({required bool isAdFree, required bool isResolved}) {
        return ProviderScope(
          overrides: [
            firebaseAuthProvider.overrideWithValue(_FakeFirebaseAuth(userB)),
            authStateProvider.overrideWith((ref) => Stream.value(userB)),
            userProvider.overrideWith((ref) => Stream.value(userBModel)),
            currentFamilyProvider.overrideWith((ref) => Stream.value(family)),
            familyMembersProvider.overrideWith((ref) => Stream.value([userBModel])),
            hasRealFamilyProvider.overrideWithValue(true),
            isAdFreeProvider.overrideWithValue(isAdFree),
            isEntitlementResolvedProvider.overrideWithValue(isResolved),
            purchaseControllerProvider.overrideWith(
              (ref) => PurchaseController(ref),
            ),
          ],
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: Locale('tr'),
            home: ProfileScreen(),
          ),
        );
      }

      // 1. Unresolved entitlement -> purchase card hidden
      await tester.pumpWidget(buildProfile(isAdFree: false, isResolved: false));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.payment_rounded), findsNothing);

      // 2. Family-covered user -> purchase card hidden
      await tester.pumpWidget(buildProfile(isAdFree: true, isResolved: true));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.payment_rounded), findsNothing);

      // 3. Free resolved user -> purchase card visible
      await tester.pumpWidget(buildProfile(isAdFree: false, isResolved: true));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.payment_rounded), findsOneWidget);
    });
  });
}
