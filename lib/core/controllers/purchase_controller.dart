import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../providers/ad_provider.dart';
import '../providers/purchase_provider.dart';
import '../services/ad_service.dart';

final purchaseControllerProvider = StateNotifierProvider<PurchaseController, bool>((ref) {
  return PurchaseController(ref);
});

/// RevenueCat satın alma ve geri yükleme işlemlerini yöneten Controller.
class PurchaseController extends StateNotifier<bool> {
  final Ref _ref;

  PurchaseController(this._ref) : super(false);

  /// Seçili paketi satın alır ve PRO statüsünü günceller.
  Future<bool> purchasePackage(Package package) async {
    state = true;
    try {
      final service = _ref.read(purchaseServiceProvider);
      final customerInfo = await service.purchasePackage(package);
      final isEntitled = service.hasActiveEntitlement(customerInfo);

      if (isEntitled) {
        await _applyProSuccess();
        return true;
      }
      return false;
    } catch (e) {
      rethrow;
    } finally {
      state = false;
    }
  }

  /// Geçmiş satın alımları geri yükler (Restore Purchases).
  Future<bool> restorePurchases() async {
    state = true;
    try {
      final service = _ref.read(purchaseServiceProvider);
      final customerInfo = await service.restorePurchases();
      final isEntitled = service.hasActiveEntitlement(customerInfo);

      if (isEntitled) {
        await _applyProSuccess();
        return true;
      }
      return false;
    } catch (e) {
      rethrow;
    } finally {
      state = false;
    }
  }

  /// Satın alma veya geri yükleme başarılı olduğunda bellek içi flag'i ve provider'ları yeniler.
  /// Firestore abonelik durumları yalnızca sunucu (RevenueCat webhook / callable) tarafından yazılır.
  Future<void> _applyProSuccess() async {
    AdService.instance.setPremium(true);
    try {
      await _ref.read(purchaseServiceProvider).syncServerEntitlement();
    } catch (_) {}
    _ref.invalidate(customerInfoProvider);
    _ref.invalidate(familyEntitlementProvider);
  }
}
