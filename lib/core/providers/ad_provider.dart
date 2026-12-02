import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../config/ad_config.dart';
import '../services/ad_service.dart';
import 'purchase_provider.dart';
import 'user_provider.dart';
import '../../features/profile/providers/family_provider.dart';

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
        return (snapshot.data()!['isAdFree'] as bool?) ?? false;
      });
});

/// Aile bazlı reklamsız mod durumunu dinleyen provider.
///
/// Öncelik sırası:
///  1. Sunucu tarafından doğrulanmış `familyEntitlements/{familyId}.isAdFree` (varsa kesin kaynak)
///  2. Bireysel doğrulanmış RevenueCat entitlement (kimlik senkronizeyse)
///  3. Geçici legacy uyumluluk bayrağı (`AdConfig.enableLegacyFamilyAdFreeFallback`) — yalnızca
///     doğrulanmış doküman henüz yoksa kullanılır; açıkça `false` ise asla geri dönülmez.
final isAdFreeProvider = StateNotifierProvider<_AdFreeNotifier, bool>((ref) {
  return _AdFreeNotifier(ref);
});

class _AdFreeNotifier extends StateNotifier<bool> {
  _AdFreeNotifier(this._ref) : super(false) {
    _init();
  }

  final Ref _ref;

  void _init() {
    _ref.listen<AsyncValue<dynamic>>(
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
    final familyAsync = _ref.read(currentFamilyProvider);
    final entitlementAsync = _ref.read(familyEntitlementProvider);

    if (familyAsync.isLoading || familyAsync.hasError) {
      AdService.instance.clearPremiumResolution();
      return;
    }

    final isIdentityReady = _ref.read(revenueCatIdentityReadyProvider);
    final customerInfo = _ref.read(customerInfoProvider).valueOrNull;
    final hasIndividualRc = isIdentityReady &&
        customerInfo != null &&
        _ref.read(purchaseServiceProvider).hasActiveEntitlement(customerInfo);

    final family = familyAsync.valueOrNull;
    if (family == null) {
      _update(hasIndividualRc);
      return;
    }

    if (entitlementAsync.isLoading || entitlementAsync.hasError) {
      AdService.instance.clearPremiumResolution();
      return;
    }

    final verifiedFamilyAdFree = entitlementAsync.valueOrNull;
    final bool familyAdFree;
    if (verifiedFamilyAdFree != null) {
      // Doğrulanmış sunucu dokümanı mevcutsa kesin kaynak budur; legacy bayrağa asla düşülmez.
      familyAdFree = verifiedFamilyAdFree;
    } else if (AdConfig.enableLegacyFamilyAdFreeFallback) {
      familyAdFree = (family.isAdFree as bool?) ?? false;
    } else {
      familyAdFree = false;
    }

    _update(familyAdFree || hasIndividualRc);
  }

  void _update(bool value) {
    if (state != value) {
      state = value;
    }
    AdService.instance.setPremium(value);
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
