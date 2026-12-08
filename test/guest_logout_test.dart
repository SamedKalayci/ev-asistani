import 'dart:async';

import 'package:ev_asistani/core/providers/ad_provider.dart';
import 'package:ev_asistani/core/providers/purchase_provider.dart';
import 'package:ev_asistani/core/providers/user_provider.dart';
import 'package:ev_asistani/core/services/ad_service.dart';
import 'package:ev_asistani/core/services/purchase_service.dart';
import 'package:ev_asistani/core/services/storage_service.dart';
import 'package:ev_asistani/core/theme/app_theme.dart';
import 'package:ev_asistani/features/profile/providers/family_provider.dart';
import 'package:ev_asistani/features/profile/repository/auth_repository.dart';
import 'package:ev_asistani/features/profile/screens/profile_screen.dart';
import 'package:ev_asistani/l10n/app_localizations.dart';
import 'package:ev_asistani/shared/models/family_model.dart';
import 'package:ev_asistani/shared/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeUserInfo extends Fake implements UserInfo {
  _FakeUserInfo(this._providerId);

  final String _providerId;

  @override
  String get providerId => _providerId;
}

class _FakeFirebaseUser extends Fake implements User {
  _FakeFirebaseUser({
    required this.uidValue,
    required this.anonymous,
    List<String> providers = const [],
  }) : _providerData = providers.map(_FakeUserInfo.new).toList();

  final String uidValue;
  final bool anonymous;
  final List<UserInfo> _providerData;

  @override
  String get uid => uidValue;

  @override
  bool get isAnonymous => anonymous;

  @override
  List<UserInfo> get providerData => _providerData;
}

class _FakeFirebaseAuth extends Fake implements FirebaseAuth {
  _FakeFirebaseAuth(this._user);

  final User? _user;

  @override
  User? get currentUser => _user;
}

class _FakePurchaseService extends Fake implements PurchaseService {
  @override
  Stream<CustomerInfo> get customerInfoStream => const Stream.empty();

  @override
  Future<bool> syncIdentity(String? uid) async => true;

  @override
  Future<bool> syncServerEntitlement() async => false;

  @override
  Future<CustomerInfo?> getCustomerInfo() async => null;

  @override
  bool hasActiveEntitlement(CustomerInfo? customerInfo) => false;
}

class _FakeStorageService extends Fake implements StorageService {
  @override
  Future<void> clearCache() async {}
}

class _SpyAuthRepository extends Fake implements AuthRepository {
  int deleteAccountCalls = 0;
  int signOutCalls = 0;
  String? lastDeletedUid;
  FamilyModel? lastDeletedFamily;
  Future<void> Function()? onDeleteAccount;

  @override
  Future<void> deleteAccount({
    required String uid,
    FamilyModel? currentFamily,
    String? password,
  }) async {
    deleteAccountCalls++;
    lastDeletedUid = uid;
    lastDeletedFamily = currentFamily;
    if (onDeleteAccount != null) {
      await onDeleteAccount!();
    }
  }

  @override
  Future<void> signOut() async {
    signOutCalls++;
  }
}

Widget _buildTestApp({
  required _FakeFirebaseAuth fakeAuth,
  required _SpyAuthRepository spyAuthRepo,
  required UserModel currentUser,
  FamilyModel? currentFamily,
  bool isPro = true,
  Widget? overrideChild,
}) {
  return ProviderScope(
    overrides: [
      firebaseAuthProvider.overrideWithValue(fakeAuth),
      authStateProvider.overrideWith((ref) => Stream.value(fakeAuth.currentUser)),
      authRepositoryProvider.overrideWithValue(spyAuthRepo),
      userProvider.overrideWith((ref) => Stream.value(currentUser)),
      currentFamilyProvider.overrideWith((ref) => Stream.value(currentFamily)),
      familyMembersProvider.overrideWith(
        (ref) => Stream.value([currentUser]),
      ),
      hasRealFamilyProvider.overrideWithValue(currentFamily != null),
      isAdFreeProvider.overrideWithValue(isPro),
      isEntitlementResolvedProvider.overrideWithValue(true),
      isProUserProvider.overrideWithValue(isPro),
      purchaseServiceProvider.overrideWithValue(_FakePurchaseService()),
      storageServiceProvider.overrideWithValue(_FakeStorageService()),
    ],
    child: MaterialApp(
      theme: AppTheme.lightTheme,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: overrideChild ?? const ProfileScreen(),
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const blockedChannels = [
    'plugins.flutter.io/google_mobile_ads/ump',
    'plugins.flutter.io/google_mobile_ads',
    'app_tracking_transparency',
  ];

  setUp(() {
    SharedPreferences.setMockInitialValues({'app_locale': 'en'});
    AdService.instance.resetForTesting();

    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    for (final channel in blockedChannels) {
      messenger.setMockMessageHandler(
        channel,
        (_) async => const StandardMethodCodec().encodeErrorEnvelope(
          code: 'TEST_ISOLATED',
          message: 'Isolated in widget test',
        ),
      );
    }
  });

  tearDown(() {
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    for (final channel in blockedChannels) {
      messenger.setMockMessageHandler(channel, null);
    }
  });

  testWidgets('anonymous guest logout invokes deleteAccount (not signOut) with family context',
      (WidgetTester tester) async {
    final fakeUser = _FakeFirebaseUser(
      uidValue: 'guest-uid-1',
      anonymous: true,
    );
    final fakeAuth = _FakeFirebaseAuth(fakeUser);
    final spyRepo = _SpyAuthRepository();
    final userModel = UserModel(
      uid: 'guest-uid-1',
      name: 'Guest',
      email: '',
      familyId: 'fam-pro-1',
      role: UserRole.member,
    );
    final familyModel = FamilyModel(
      familyId: 'fam-pro-1',
      familyName: 'Test Family',
      memberUids: ['owner-uid-1', 'guest-uid-1'],
      createdBy: 'owner-uid-1',
    );

    await tester.pumpWidget(
      _buildTestApp(
        fakeAuth: fakeAuth,
        spyAuthRepo: spyRepo,
        currentUser: userModel,
        currentFamily: familyModel,
      ),
    );
    await tester.pumpAndSettle();

    final signOutFinder = find.text('Sign Out');
    await tester.ensureVisible(signOutFinder);
    await tester.tap(signOutFinder);
    await tester.pumpAndSettle();

    // Anonymous logout warning & Link Account option should appear.
    expect(find.text('Sign Out from Guest Account'), findsOneWidget);
    expect(find.text('Link Account'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Sign Out'));
    await tester.pumpAndSettle();

    expect(spyRepo.deleteAccountCalls, 1);
    expect(spyRepo.signOutCalls, 0);
    expect(spyRepo.lastDeletedUid, 'guest-uid-1');
    expect(spyRepo.lastDeletedFamily?.familyId, 'fam-pro-1');
  });

  testWidgets('registered user logout calls signOut without deleting account',
      (WidgetTester tester) async {
    final fakeUser = _FakeFirebaseUser(
      uidValue: 'reg-uid-1',
      anonymous: false,
      providers: const ['google.com'],
    );
    final fakeAuth = _FakeFirebaseAuth(fakeUser);
    final spyRepo = _SpyAuthRepository();
    final userModel = UserModel(
      uid: 'reg-uid-1',
      name: 'Registered User',
      email: 'user@example.com',
      familyId: 'fam-pro-1',
      role: UserRole.owner,
    );
    final familyModel = FamilyModel(
      familyId: 'fam-pro-1',
      familyName: 'Test Family',
      memberUids: ['reg-uid-1'],
      createdBy: 'reg-uid-1',
    );

    await tester.pumpWidget(
      _buildTestApp(
        fakeAuth: fakeAuth,
        spyAuthRepo: spyRepo,
        currentUser: userModel,
        currentFamily: familyModel,
      ),
    );
    await tester.pumpAndSettle();

    final signOutFinder = find.text('Sign Out');
    await tester.ensureVisible(signOutFinder);
    await tester.tap(signOutFinder);
    await tester.pumpAndSettle();

    expect(find.text('Sign Out from Guest Account'), findsNothing);
    expect(find.text('Link Account'), findsNothing);

    await tester.tap(find.widgetWithText(FilledButton, 'Sign Out'));
    await tester.pumpAndSettle();

    expect(spyRepo.signOutCalls, 1);
    expect(spyRepo.deleteAccountCalls, 0);
  });

  testWidgets('failed anonymous deletion shows error SnackBar and does not call signOut',
      (WidgetTester tester) async {
    final fakeUser = _FakeFirebaseUser(
      uidValue: 'guest-uid-err',
      anonymous: true,
    );
    final fakeAuth = _FakeFirebaseAuth(fakeUser);
    final spyRepo = _SpyAuthRepository()
      ..onDeleteAccount = () async {
        throw Exception('network-failure');
      };
    final userModel = UserModel(
      uid: 'guest-uid-err',
      name: 'Guest',
      email: '',
    );

    await tester.pumpWidget(
      _buildTestApp(
        fakeAuth: fakeAuth,
        spyAuthRepo: spyRepo,
        currentUser: userModel,
      ),
    );
    await tester.pumpAndSettle();

    final signOutFinder = find.text('Sign Out');
    await tester.ensureVisible(signOutFinder);
    await tester.tap(signOutFinder);
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilledButton, 'Sign Out'));
    await tester.pumpAndSettle();

    expect(spyRepo.deleteAccountCalls, 1);
    expect(spyRepo.signOutCalls, 0);
    expect(find.byType(SnackBar), findsOneWidget);
  });

  testWidgets('in-flight loading guard prevents duplicate calls and handles mid-request unmount safely',
      (WidgetTester tester) async {
    final completer = Completer<void>();
    final fakeUser = _FakeFirebaseUser(
      uidValue: 'guest-uid-inflight',
      anonymous: true,
    );
    final fakeAuth = _FakeFirebaseAuth(fakeUser);
    final spyRepo = _SpyAuthRepository()
      ..onDeleteAccount = () => completer.future;
    final userModel = UserModel(
      uid: 'guest-uid-inflight',
      name: 'Guest',
      email: '',
    );

    await tester.pumpWidget(
      _buildTestApp(
        fakeAuth: fakeAuth,
        spyAuthRepo: spyRepo,
        currentUser: userModel,
      ),
    );
    await tester.pumpAndSettle();

    final signOutFinder = find.text('Sign Out');
    await tester.ensureVisible(signOutFinder);
    await tester.tap(signOutFinder);
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(FilledButton, 'Sign Out'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(spyRepo.deleteAccountCalls, 1);

    // Tapping Sign Out tile while request is in-flight should be ignored.
    await tester.tap(signOutFinder);
    await tester.pump();
    expect(spyRepo.deleteAccountCalls, 1);

    // Simulate auth change redirecting away from ProfileScreen before completion.
    await tester.pumpWidget(const SizedBox.shrink());
    completer.complete();
    await tester.pump();

    expect(tester.takeException(), isNull);
  });
}
