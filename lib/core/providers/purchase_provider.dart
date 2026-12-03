import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../services/purchase_service.dart';
import 'ad_provider.dart';
import 'user_provider.dart';

/// PurchaseService singleton provider.
final purchaseServiceProvider = Provider<PurchaseService>((ref) {
  return PurchaseService.instance;
});

/// RevenueCat kimliğinin aktif Firebase oturumuyla senkronize olup olmadığını izler.
final revenueCatIdentityReadyProvider =
    StateNotifierProvider<_RevenueCatIdentityNotifier, bool>((ref) {
  return _RevenueCatIdentityNotifier(ref);
});

class _RevenueCatIdentityNotifier extends StateNotifier<bool> {
  _RevenueCatIdentityNotifier(this._ref) : super(false) {
    _init();
  }

  final Ref _ref;
  int _syncSeq = 0;

  void _init() {
    _ref.listen<AsyncValue<User?>>(authStateProvider, (_, next) {
      final seq = ++_syncSeq;
      next.when(
        loading: () {
          state = false;
        },
        error: (_, _) {
          state = false;
        },
        data: (user) {
          state = false;
          unawaited(_sync(user?.uid, seq));
        },
      );
    }, fireImmediately: true);
  }

  Future<void> _sync(String? uid, int seq) async {
    final service = _ref.read(purchaseServiceProvider);
    final synced = await service.syncIdentity(uid);
    if (!mounted || seq != _syncSeq) return;
    state = synced;
  }
}

/// RevenueCat CustomerInfo yayıncısı.
final customerInfoProvider = FutureProvider<CustomerInfo?>((ref) async {
  final isIdentityReady = ref.watch(revenueCatIdentityReadyProvider);
  if (!isIdentityReady) return null;
  final service = ref.watch(purchaseServiceProvider);
  final sub = service.customerInfoStream.listen((_) {
    ref.invalidateSelf();
  });
  ref.onDispose(sub.cancel);
  final info = await service.getCustomerInfo();
  if (service.hasActiveEntitlement(info)) {
    unawaited(service.syncServerEntitlement());
  }
  return info;
});

/// Kullanıcının PRO / Reklamsız durumunu dinleyen temel Riverpod provider (`isProUserProvider`).
final isProUserProvider = Provider<bool>((ref) {
  return ref.watch(isAdFreeProvider);
});
