import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import '../config/env_config.dart';

/// RevenueCat In-App Purchase ve Subscription altyapısını yöneten singleton servis.
class PurchaseService {
  PurchaseService._();
  static final PurchaseService instance = PurchaseService._();

  bool _isInitialized = false;
  String? _syncedUserId;
  bool _isIdentitySynced = false;
  int _syncRequestId = 0;
  Future<void> _identityQueue = Future<void>.value();

  bool get isIdentitySynced => _isIdentitySynced;
  String? get syncedUserId => _syncedUserId;

  /// RevenueCat SDK'sını başlatır (Web ve masaüstü platformlarında güvenle bypass eder).
  Future<void> init({String? userId}) async {
    if (kIsWeb || _isInitialized) return;
    if (!Platform.isAndroid && !Platform.isIOS) return;

    try {
      final apiKey = Platform.isAndroid 
          ? EnvConfig.revenueCatApiKeyAndroid 
          : EnvConfig.revenueCatApiKeyIOS;
      final configuration = PurchasesConfiguration(apiKey);
      if (userId != null && userId.isNotEmpty) {
        configuration.appUserID = userId;
      }
      await Purchases.configure(configuration);
      _isInitialized = true;
    } catch (e) {
      debugPrint('RevenueCat configure uyarısı/hatası: $e');
    }
  }

  /// Firebase UID ile RevenueCat kimliğini sırayla (yarış durumu olmadan) senkronize eder.
  Future<bool> syncIdentity(String? uid) {
    final targetUid = (uid != null && uid.isNotEmpty) ? uid : null;
    final requestId = ++_syncRequestId;
    _isIdentitySynced = false;

    final completer = Completer<bool>();
    _identityQueue = _identityQueue.then((_) async {
      var success = false;
      try {
        if (kIsWeb || !_isInitialized) {
          if (requestId == _syncRequestId) {
            _syncedUserId = targetUid;
            _isIdentitySynced = true;
          }
          success = true;
        } else if (targetUid != null) {
          final currentId = await Purchases.appUserID;
          if (currentId != targetUid) {
            await Purchases.logIn(targetUid);
          }
          if (requestId == _syncRequestId) {
            _syncedUserId = targetUid;
            _isIdentitySynced = true;
          }
          success = true;
        } else {
          if (!(await Purchases.isAnonymous)) {
            await Purchases.logOut();
          }
          if (requestId == _syncRequestId) {
            _syncedUserId = null;
            _isIdentitySynced = true;
          }
          success = true;
        }
      } catch (e) {
        if (requestId == _syncRequestId) {
          _isIdentitySynced = false;
        }
        debugPrint('RevenueCat identity sync error: $e');
        success = false;
      } finally {
        if (!completer.isCompleted) {
          completer.complete(success);
        }
      }
    });

    return completer.future;
  }

  /// Mevcut kullanıcı satın alım paketlerini (Offerings) getirir.
  Future<Offerings?> getOfferings() async {
    if (kIsWeb || !_isInitialized) return null;
    try {
      return await Purchases.getOfferings();
    } catch (e) {
      debugPrint('Error getting offerings: $e');
      return null;
    }
  }

  /// Belirli bir paketi satın alır.
  Future<CustomerInfo?> purchasePackage(Package package) async {
    if (kIsWeb || !_isInitialized) return null;
    if (!_isIdentitySynced || _syncedUserId == null) {
      throw StateError('Abonelik kimliği doğrulanamadı. Lütfen tekrar deneyin.');
    }
    try {
      final customerInfo = await Purchases.purchasePackage(package);
      return customerInfo;
    } catch (e) {
      debugPrint('Purchase package error: $e');
      rethrow;
    }
  }

  /// Geçmiş satın alımları geri yükler.
  Future<CustomerInfo?> restorePurchases() async {
    if (kIsWeb || !_isInitialized) return null;
    if (!_isIdentitySynced || _syncedUserId == null) {
      throw StateError('Abonelik kimliği doğrulanamadı. Lütfen tekrar deneyin.');
    }
    try {
      final customerInfo = await Purchases.restorePurchases();
      return customerInfo;
    } catch (e) {
      debugPrint('Restore purchases error: $e');
      rethrow;
    }
  }

  /// Müşteri bilgilerini ve aktif aboneliklerini (CustomerInfo) sorgular.
  Future<CustomerInfo?> getCustomerInfo() async {
    if (kIsWeb || !_isInitialized || !_isIdentitySynced || _syncedUserId == null) {
      return null;
    }
    try {
      return await Purchases.getCustomerInfo();
    } catch (e) {
      debugPrint('Error getting customer info: $e');
      return null;
    }
  }

  /// Müşterinin aktif 'remove_ads', 'pro' veya 'premium' hakkı (Entitlement) var mı kontrol eder.
  bool hasActiveEntitlement(CustomerInfo? customerInfo) {
    if (customerInfo == null) return false;
    final entitlements = customerInfo.entitlements.all;
    return (entitlements['remove_ads']?.isActive ?? false) ||
        (entitlements['pro']?.isActive ?? false) ||
        (entitlements['premium']?.isActive ?? false);
  }
}
