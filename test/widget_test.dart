import 'package:ev_asistani/app.dart';
import 'package:ev_asistani/core/providers/ad_provider.dart';
import 'package:ev_asistani/core/providers/purchase_provider.dart';
import 'package:ev_asistani/core/providers/user_provider.dart';
import 'package:ev_asistani/core/services/ad_service.dart';
import 'package:ev_asistani/core/services/purchase_service.dart';
import 'package:ev_asistani/core/services/storage_service.dart';
import 'package:ev_asistani/features/onboarding/screens/onboarding_screen.dart';
import 'package:ev_asistani/features/profile/providers/family_provider.dart';
import 'package:ev_asistani/features/splash/screens/splash_screen.dart';
import 'package:ev_asistani/shared/models/family_model.dart';
import 'package:ev_asistani/shared/models/user_model.dart';
import 'package:ev_asistani/shared/services/shopping_list_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

class _FakeShoppingListService implements ShoppingListService {
  @override
  Future<void> addBulkItems(List<String> items) async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const blockedChannels = [
    'plugins.flutter.io/google_mobile_ads/ump',
    'plugins.flutter.io/google_mobile_ads',
    'app_tracking_transparency',
  ];

  setUp(() {
    SharedPreferences.setMockInitialValues({});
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

  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          shoppingListServiceProvider.overrideWithValue(
            _FakeShoppingListService(),
          ),
          bootstrapAuthProvider.overrideWith((ref) async => null),
          authStateProvider.overrideWith((ref) => Stream<User?>.value(null)),
          userProvider.overrideWith((ref) => Stream<UserModel?>.value(null)),
          currentFamilyProvider.overrideWith(
            (ref) => Stream<FamilyModel?>.value(null),
          ),
          familyEntitlementProvider.overrideWith(
            (ref) => Stream<bool?>.value(null),
          ),
          purchaseServiceProvider.overrideWithValue(_FakePurchaseService()),
          storageServiceProvider.overrideWithValue(_FakeStorageService()),
        ],
        child: const EvAsistaniApp(),
      ),
    );

    await tester.pump();

    expect(find.byType(EvAsistaniApp), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(SplashScreen), findsOneWidget);

    // Advance past the 1000ms ads/ATT startup delay and 1500ms splash timer.
    await tester.pump(const Duration(milliseconds: 1600));

    // Pump bounded transition frames until GoRouter finishes removing SplashScreen.
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
      if (find.byType(OnboardingScreen).evaluate().isNotEmpty &&
          find.byType(SplashScreen).evaluate().isEmpty) {
        break;
      }
    }
    await tester.pump();

    expect(find.byType(OnboardingScreen), findsOneWidget);
    expect(find.byType(SplashScreen), findsNothing);
  });
}
