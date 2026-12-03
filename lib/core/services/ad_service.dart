import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';

import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/ad_config.dart';
import '../config/env_config.dart';

/// Google Mobile Ads (AdMob) ve Freemium altyapısını yöneten singleton servis.
///
/// Interstitial (Geçiş) ve Rewarded (Ödüllü) reklam yükleme,
/// frekans sınırlama (Frequency Capping) ve `isPremium` kontrolü sağlar.
class AdService {
  AdService._();
  static final AdService instance = AdService._();

  static const String _prefDailyDateKey = 'interstitial_impression_date';
  static const String _prefDailyCountKey = 'interstitial_daily_count';
  static const String _prefLastImpressionTsKey =
      'interstitial_last_impression_ts';

  final DateTime _sessionStartTime = DateTime.now();
  bool _isInitialized = false;
  bool _canRequestAds = false;
  bool _isPremiumResolved = false;
  bool _isShowingInterstitial = false;

  bool get canRequestAds => _canRequestAds;

  bool get isPremiumResolved => _isPremiumResolved;

  /// Freemium kontrol bayrağı (Varsayılan: false).
  /// [isPremium] true ise Interstitial reklamlar gösterilmez.
  bool isPremium = false;

  void setPremium(bool value) {
    _isPremiumResolved = true;
    isPremium = value;
    if (value) {
      _preloadedInterstitialAd?.dispose();
      _preloadedInterstitialAd = null;
      _preloadedRewardedAd?.dispose();
      _preloadedRewardedAd = null;
    } else if (_isInitialized && _canRequestAds && AdConfig.enableInterstitialAds) {
      preloadInterstitialAd();
    }
  }

  void clearPremiumResolution() => _isPremiumResolved = false;

  @visibleForTesting
  void resetForTesting() {
    _isInitialized = false;
    _canRequestAds = false;
    _isPremiumResolved = false;
    _isShowingInterstitial = false;
    isPremium = false;
    _preloadedInterstitialAd?.dispose();
    _preloadedInterstitialAd = null;
    _preloadedRewardedAd?.dispose();
    _preloadedRewardedAd = null;
    _isInterstitialLoading = false;
    _isRewardedLoading = false;
    _sessionFeatureCounts.clear();
  }

  InterstitialAd? _preloadedInterstitialAd;
  bool _isInterstitialLoading = false;

  RewardedAd? _preloadedRewardedAd;
  bool _isRewardedLoading = false;


  // ── Ad Unit ID'leri ──────────────────────────────────────────────────────

  static String get bannerAdUnitId {
    if (kIsWeb) return '';
    if (Platform.isAndroid) {
      return EnvConfig.admobBannerIdAndroid;
    } else if (Platform.isIOS) {
      return EnvConfig.admobBannerIdIOS;
    }
    return '';
  }

  static String get interstitialAdUnitId {
    if (kIsWeb) return '';
    if (Platform.isAndroid) {
      return EnvConfig.admobInterstitialIdAndroid;
    } else if (Platform.isIOS) {
      return EnvConfig.admobInterstitialIdIOS;
    }
    return '';
  }

  static String get rewardedAdUnitId {
    if (kIsWeb) return '';
    if (Platform.isAndroid) {
      return EnvConfig.admobRewardedIdAndroid;
    } else if (Platform.isIOS) {
      return EnvConfig.admobRewardedIdIOS;
    }
    return '';
  }

  // ── Başlatma ve Google UMP Rıza Yönetimi ──────────────────────────────────

  /// Google UMP (User Messaging Platform) rıza akışını çalıştırır.
  /// Reklam isteği yalnızca `canRequestAds()` izin verirse `true` döner.
  Future<bool> _gatherConsent() async {
    if (kIsWeb) return false;
    final completer = Completer<bool>();

    try {
      final params = ConsentRequestParameters();
      ConsentInformation.instance.requestConsentInfoUpdate(
        params,
        () async {
          try {
            await ConsentForm.loadAndShowConsentFormIfRequired(
              (formError) async {
                if (formError != null) {
                  debugPrint('UMP form error: ${formError.message}');
                }
                final allowed = await ConsentInformation.instance.canRequestAds();
                _canRequestAds = allowed;
                if (!completer.isCompleted) completer.complete(allowed);
              },
            );
          } catch (e) {
            debugPrint('UMP consent form error: $e');
            final allowed = await ConsentInformation.instance.canRequestAds();
            _canRequestAds = allowed;
            if (!completer.isCompleted) completer.complete(allowed);
          }
        },
        (error) async {
          debugPrint('UMP consent info update error: ${error.message}');
          try {
            final allowed = await ConsentInformation.instance.canRequestAds();
            _canRequestAds = allowed;
            if (!completer.isCompleted) completer.complete(allowed);
          } catch (_) {
            _canRequestAds = false;
            if (!completer.isCompleted) completer.complete(false);
          }
        },
      );
    } catch (e) {
      debugPrint('UMP gatherConsent error: $e');
      _canRequestAds = false;
      if (!completer.isCompleted) completer.complete(false);
    }

    return completer.future;
  }

  /// UMP rıza kontrolünün ardından AdMob SDK'sını başlatır (Web ortamında çalıştırmaz).
  Future<void> init() async {
    if (kIsWeb || _isInitialized) return;
    try {
      final allowed = await _gatherConsent();
      if (!allowed) {
        debugPrint('UMP consent denied or pending; skipping AdMob initialization.');
        return;
      }
      await MobileAds.instance.initialize();
      _isInitialized = true;
      debugPrint('AdMob SDK başarıyla başlatıldı.');
      if (_isPremiumResolved && !isPremium) {
        if (AdConfig.enableInterstitialAds) preloadInterstitialAd();
        if (AdConfig.enableRewardedAds) preloadRewardedAd();
      }
    } catch (e) {
      debugPrint('AdMob SDK başlatılırken hata: $e');
    }
  }


  // ── Geçiş Reklamı (Interstitial) Ön Yükleme ve Gösterim ──────────────────

  /// Geçiş reklamını arka planda sessizce yükler.
  void preloadInterstitialAd() {
    if (!AdConfig.enableInterstitialAds ||
        kIsWeb ||
        !_canRequestAds ||
        !_isPremiumResolved ||
        isPremium ||
        _isInterstitialLoading ||
        _preloadedInterstitialAd != null) {
      return;
    }
    _isInterstitialLoading = true;
    
    InterstitialAd.load(
      adUnitId: interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _isInterstitialLoading = false;
          if (isPremium || !_isPremiumResolved) {
            ad.dispose();
            return;
          }
          _preloadedInterstitialAd = ad;
          debugPrint('Interstitial ad preloaded.');
        },
        onAdFailedToLoad: (error) {
          _isInterstitialLoading = false;
          debugPrint('Interstitial preloading failed: $error');
        },
      ),
    );
  }

  Future<bool> _canShowInterstitialNow() async {
    if (!AdConfig.enableInterstitialAds ||
        kIsWeb ||
        !_canRequestAds ||
        !_isPremiumResolved ||
        isPremium ||
        _isShowingInterstitial) {
      return false;
    }
    if (DateTime.now().difference(_sessionStartTime) <
        AdConfig.initialSessionGracePeriod) {
      return false;
    }
    try {
      final prefs = await SharedPreferences.getInstance();
      final todayStr = _getTodayDateString();
      final storedDate = prefs.getString(_prefDailyDateKey) ?? '';
      final dailyCount =
          storedDate == todayStr ? (prefs.getInt(_prefDailyCountKey) ?? 0) : 0;
      if (dailyCount >= AdConfig.maxDailyInterstitialImpressions) {
        return false;
      }

      final lastTs = prefs.getInt(_prefLastImpressionTsKey);
      if (lastTs != null) {
        final elapsed = DateTime.now().difference(
          DateTime.fromMillisecondsSinceEpoch(lastTs),
        );
        if (elapsed < AdConfig.interstitialCooldown) {
          return false;
        }
      }
      return true;
    } catch (e) {
      debugPrint('Interstitial eligibility check error: $e');
      return false;
    }
  }

  Future<void> _recordInterstitialImpression() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final todayStr = _getTodayDateString();
      final storedDate = prefs.getString(_prefDailyDateKey) ?? '';
      final currentCount =
          storedDate == todayStr ? (prefs.getInt(_prefDailyCountKey) ?? 0) : 0;
      await prefs.setString(_prefDailyDateKey, todayStr);
      await prefs.setInt(_prefDailyCountKey, currentCount + 1);
      await prefs.setInt(
        _prefLastImpressionTsKey,
        DateTime.now().millisecondsSinceEpoch,
      );
    } catch (e) {
      debugPrint('Interstitial impression record error: $e');
    }
  }

  /// Önceden yüklenmiş reklamı gösterir ve hemen yenisini yüklemeye başlar.
  Future<void> showInterstitialAd() async {
    if (!await _canShowInterstitialNow()) return;
    if (isPremium || !_isPremiumResolved) return;

    final ad = _preloadedInterstitialAd;
    if (ad == null) {
      debugPrint('Ad not ready, skipping without interrupting UX.');
      preloadInterstitialAd();
      return;
    }

    _preloadedInterstitialAd = null;
    _isShowingInterstitial = true;

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (_) {
        _recordInterstitialImpression();
      },
      onAdDismissedFullScreenContent: (ad) {
        _isShowingInterstitial = false;
        ad.dispose();
        preloadInterstitialAd();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        _isShowingInterstitial = false;
        ad.dispose();
        preloadInterstitialAd();
      },
    );

    try {
      await ad.show();
    } catch (e) {
      _isShowingInterstitial = false;
      ad.dispose();
      debugPrint('Interstitial show error: $e');
    }
  }

  final Map<String, int> _sessionFeatureCounts = {};

  /// Belirtilen [featureKey] için sayacı hafızada (in-memory / oturum bazlı) 1 artırır.
  /// Uygulama kapandığında / yeniden başlatıldığında sayaçlar sıfırlanıp başa sarar.
  /// [interval] değerine ulaşıldığında (veya [triggerFirst] true olup 1. elemana ulaşıldığında)
  /// Geçiş Reklamını (InterstitialAd) tetikler.
  Future<void> handleSessionFeatureAdTrigger(
    String featureKey,
    int interval, {
    bool triggerFirst = false,
  }) async {
    if (!AdConfig.enableInterstitialAds ||
        kIsWeb ||
        !_isPremiumResolved ||
        isPremium ||
        interval <= 0) {
      return;
    }

    try {
      final currentCount = (_sessionFeatureCounts[featureKey] ?? 0) + 1;
      _sessionFeatureCounts[featureKey] = currentCount;

      if (triggerFirst) {
        if (currentCount % interval == 1) {
          await showInterstitialAd();
        }
      } else {
        if (currentCount % interval == 0) {
          await showInterstitialAd();
        }
      }
    } catch (e) {
      debugPrint('Session ad trigger error: $e');
    }
  }

  /// Belirtilen [featureKey] (örn: 'expiration_add_count') için reklam eşiklerini kontrol eder.
  /// Her gün ilk işlemde sayaçları sıfırlar. [thresholds] değerlerinden birine ulaşılırsa reklam gösterir.
  Future<void> handleFeatureAdTrigger(String featureKey, List<int> thresholds) async {
    if (!AdConfig.enableInterstitialAds ||
        kIsWeb ||
        !_isPremiumResolved ||
        isPremium) {
      return;
    }
    
    try {
      final prefs = await SharedPreferences.getInstance();
      final todayStr = _getTodayDateString();
      final lastResetDate = prefs.getString('last_ad_reset_date') ?? '';
      
      if (lastResetDate != todayStr) {
        // Gün değiştiyse sayaçları sıfırla
        await prefs.setInt('expiration_add_count', 0);
        await prefs.setInt('warranty_add_count', 0);
        await prefs.setInt('shopping_add_count', 0);
        await prefs.setString('last_ad_reset_date', todayStr);
      }
      
      final currentCount = (prefs.getInt(featureKey) ?? 0) + 1;
      await prefs.setInt(featureKey, currentCount);
      
      if (thresholds.contains(currentCount)) {
        await showInterstitialAd();
      }
    } catch (e) {
      debugPrint('Ad trigger error: $e');
    }
  }

  // ── Ödüllü Reklam (Rewarded Ad) ──────────────────────────────────────────

  /// Ödüllü reklamı arka planda sessizce yükler.
  void preloadRewardedAd() {
    if (!AdConfig.enableRewardedAds || kIsWeb || !_canRequestAds || isPremium || _isRewardedLoading || _preloadedRewardedAd != null) return;
    _isRewardedLoading = true;
    
    RewardedAd.load(
      adUnitId: rewardedAdUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _preloadedRewardedAd = ad;
          _isRewardedLoading = false;
          debugPrint('Rewarded ad preloaded.');
        },
        onAdFailedToLoad: (error) {
          _isRewardedLoading = false;
          debugPrint('Rewarded ad preloading failed: $error');
        },
      ),
    );
  }

  /// Ödüllü reklam gösterir. (Önceden yüklenmiş reklamı kullanır)
  Future<void> showRewardedAd({
    required VoidCallback onRewardEarned,
    VoidCallback? onAdFailed,
  }) async {
    if (!AdConfig.enableRewardedAds) return;
    if (kIsWeb) {
      onRewardEarned();
      return;
    }

    if (_preloadedRewardedAd != null) {
      bool rewardEarned = false;
      final ad = _preloadedRewardedAd!;
      _preloadedRewardedAd = null;

      ad.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          if (!rewardEarned) {
            onAdFailed?.call();
          }
          preloadRewardedAd(); // Yenisini yükle
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          ad.dispose();
          onAdFailed?.call();
          preloadRewardedAd(); // Yenisini yükle
        },
      );

      ad.show(
        onUserEarnedReward: (adWithoutView, reward) {
          debugPrint('Kullanıcı ödüllü reklamı tamamladı: ${reward.amount}');
          rewardEarned = true;
          onRewardEarned();
        },
      );
    } else {
      debugPrint('Ödüllü reklam hazır değil.');
      onAdFailed?.call();
      preloadRewardedAd(); // Hazır değilse yüklemeyi dene
    }
  }

  // ── Yardımcı ─────────────────────────────────────────────────────────────

  String _getTodayDateString() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }
}
