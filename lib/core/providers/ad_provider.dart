import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../../shared/models/family_model.dart';
import '../../shared/models/user_model.dart';
import '../config/ad_config.dart';
import '../services/ad_service.dart';
import 'purchase_provider.dart';
import 'user_provider.dart';
import '../../features/profile/providers/family_provider.dart';

/// Sunucu tarafından doğrulanmış aile entitlement belgesinin aktif olup olmadığını kontrol eder.
bool isFamilyEntitlementActive(Map<String, dynamic> data, {DateTime? now}) {
  if (data['isAdFree'] != true) return false;
  final rawMaxExpires = data['maxExpiresAtMs'];
  if (rawMaxExpires is num) {
    final currentMs = (now ?? DateTime.now()).millisecondsSinceEpoch;
    if (currentMs >= rawMaxExpires.toInt()) {
      return false;
    }
  }
  return true;
}

@immutable
class EntitlementResolution {
  const EntitlementResolution({
    required this.isAdFree,
    required this.isResolved,
    required this.hasPersonalEntitlement,
    required this.hasFamilyEntitlement,
  });

  const EntitlementResolution.unresolved()
      : isAdFree = false,
        isResolved = false,
        hasPersonalEntitlement = false,
        hasFamilyEntitlement = false;

  final bool isAdFree;
  final bool isResolved;
  final bool hasPersonalEntitlement;
  final bool hasFamilyEntitlement;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EntitlementResolution &&
          runtimeType == other.runtimeType &&
          isAdFree == other.isAdFree &&
          isResolved == other.isResolved &&
          hasPersonalEntitlement == other.hasPersonalEntitlement &&
          hasFamilyEntitlement == other.hasFamilyEntitlement;

  @override
  int get hashCode => Object.hash(
        isAdFree,
        isResolved,
        hasPersonalEntitlement,
        hasFamilyEntitlement,
      );
}

/// Saf entitlement çözümleme fonksiyonu (test edilebilir).
EntitlementResolution resolveAdFreeState({
  required AsyncValue<User?> authStateAsync,
  required AsyncValue<UserModel?> userAsync,
  required AsyncValue<FamilyModel?> familyAsync,
  required AsyncValue<bool?> entitlementAsync,
  required bool isIdentityReady,
  required AsyncValue<CustomerInfo?> customerInfoAsync,
  required bool hasIndividualRc,
  bool enableLegacyFallback = AdConfig.enableLegacyFamilyAdFreeFallback,
}) {
  if (authStateAsync.isLoading || authStateAsync.hasError) {
    return const EntitlementResolution.unresolved();
  }

  final authUser = authStateAsync.valueOrNull;
  if (authUser == null) {
    return const EntitlementResolution(
      isAdFree: false,
      isResolved: true,
      hasPersonalEntitlement: false,
      hasFamilyEntitlement: false,
    );
  }

  final verifiedFamilyAdFree = entitlementAsync.valueOrNull;
  final family = familyAsync.valueOrNull;
  final knownFamilyAdFree = verifiedFamilyAdFree ??
      (enableLegacyFallback && family != null ? family.isAdFree : false);

  // Bireysel doğrulanmış RevenueCat aboneliği aile durumundan bağımsız olarak korunur.
  if (hasIndividualRc) {
    return EntitlementResolution(
      isAdFree: true,
      isResolved: true,
      hasPersonalEntitlement: true,
      hasFamilyEntitlement: knownFamilyAdFree,
    );
  }

  if (!isIdentityReady ||
      customerInfoAsync.isLoading ||
      userAsync.isLoading ||
      userAsync.hasError) {
    return const EntitlementResolution.unresolved();
  }

  final user = userAsync.valueOrNull;
  final familyId = user?.familyId?.trim() ?? '';
  if (familyId.isEmpty) {
    return const EntitlementResolution(
      isAdFree: false,
      isResolved: true,
      hasPersonalEntitlement: false,
      hasFamilyEntitlement: false,
    );
  }

  if (familyAsync.isLoading ||
      familyAsync.hasError ||
      entitlementAsync.isLoading ||
      entitlementAsync.hasError) {
    return const EntitlementResolution.unresolved();
  }

  final bool familyAdFree;
  if (verifiedFamilyAdFree != null) {
    // Doğrulanmış sunucu dokümanı mevcutsa kesin kaynak budur; legacy bayrağa asla düşülmez.
    familyAdFree = verifiedFamilyAdFree;
  } else if (enableLegacyFallback && family != null) {
    familyAdFree = family.isAdFree;
  } else {
    familyAdFree = false;
  }

  return EntitlementResolution(
    isAdFree: familyAdFree,
    isResolved: true,
    hasPersonalEntitlement: false,
    hasFamilyEntitlement: familyAdFree,
  );
}

/// Sunucu tarafından doğrulanmış aile reklamsız durumunu (`familyEntitlements/{familyId}`) dinler.
/// Doküman yoksa (henüz migrasyon yapılmamış aile) `null` döner.
final familyEntitlementProvider = StreamProvider<bool?>((ref) {
  final familyId = ref.watch(activeFamilyIdProvider);
  if (familyId.isEmpty) {
    return Stream.value(null);
  }
  return ref
      .watch(firestoreProvider)
      .collection('familyEntitlements')
      .doc(familyId)
      .snapshots()
      .map((snapshot) {
        if (!snapshot.exists || snapshot.data() == null) return null;
        return isFamilyEntitlementActive(snapshot.data()!);
      });
});

/// Aile ve bireysel kaynaklardan türetilen tam entitlement çözümleme durumu.
final entitlementStateProvider =
    StateNotifierProvider<_EntitlementNotifier, EntitlementResolution>((ref) {
  return _EntitlementNotifier(ref);
});

/// Aile bazlı reklamsız mod durumunu dinleyen provider.
final isAdFreeProvider = Provider<bool>((ref) {
  return ref.watch(entitlementStateProvider).isAdFree;
});

/// Entitlement çözümlemesinin tamamlanıp tamamlanmadığını döner.
final isEntitlementResolvedProvider = Provider<bool>((ref) {
  return ref.watch(entitlementStateProvider).isResolved;
});

class _EntitlementNotifier extends StateNotifier<EntitlementResolution> {
  _EntitlementNotifier(this._ref)
      : super(const EntitlementResolution.unresolved()) {
    _init();
  }

  final Ref _ref;

  void _init() {
    _ref.listen<AsyncValue<User?>>(
      authStateProvider,
      (_, _) => _recompute(),
      fireImmediately: true,
    );

    _ref.listen<AsyncValue<UserModel?>>(
      userProvider,
      (_, _) => _recompute(),
      fireImmediately: true,
    );

    _ref.listen<AsyncValue<FamilyModel?>>(
      currentFamilyProvider,
      (_, _) => _recompute(),
      fireImmediately: true,
    );

    _ref.listen<AsyncValue<bool?>>(
      familyEntitlementProvider,
      (_, _) => _recompute(),
      fireImmediately: true,
    );

    _ref.listen<AsyncValue<CustomerInfo?>>(
      customerInfoProvider,
      (_, _) => _recompute(),
      fireImmediately: true,
    );

    _ref.listen<bool>(
      revenueCatIdentityReadyProvider,
      (_, _) => _recompute(),
      fireImmediately: true,
    );
  }

  void _recompute() {
    final authStateAsync = _ref.read(authStateProvider);
    final userAsync = _ref.read(userProvider);
    final familyAsync = _ref.read(currentFamilyProvider);
    final entitlementAsync = _ref.read(familyEntitlementProvider);
    final isIdentityReady = _ref.read(revenueCatIdentityReadyProvider);
    final customerInfoAsync = _ref.read(customerInfoProvider);
    final customerInfo = customerInfoAsync.valueOrNull;
    final hasIndividualRc = isIdentityReady &&
        customerInfo != null &&
        _ref.read(purchaseServiceProvider).hasActiveEntitlement(customerInfo);

    final resolved = resolveAdFreeState(
      authStateAsync: authStateAsync,
      userAsync: userAsync,
      familyAsync: familyAsync,
      entitlementAsync: entitlementAsync,
      isIdentityReady: isIdentityReady,
      customerInfoAsync: customerInfoAsync,
      hasIndividualRc: hasIndividualRc,
    );

    if (state != resolved) {
      state = resolved;
    }

    if (!resolved.isResolved) {
      AdService.instance.clearPremiumResolution();
    } else {
      AdService.instance.setPremium(resolved.isAdFree);
    }
  }
}

/// Aile Boyu PRO / Reklamsız Üyelik sağlayıcısı.
/// isAdFreeProvider durumunu dinler (Abonelik varsa true, yoksa false döner).
final isPremiumProvider = Provider<bool>((ref) {
  return ref.watch(isAdFreeProvider);
});

/// [AdService] singleton'ını sunan provider.
final adServiceProvider = Provider<AdService>((ref) {
  return AdService.instance;
});
