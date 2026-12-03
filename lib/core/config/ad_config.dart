class AdConfig {
  AdConfig._();

  static const bool enableBannerAds = false;
  static const bool enableInterstitialAds = true;
  static const bool enableRewardedAds = false;

  static const Duration initialSessionGracePeriod = Duration(minutes: 10);
  static const Duration interstitialCooldown = Duration(minutes: 10);
  static const int maxDailyInterstitialImpressions = 3;

  static const int shoppingInterstitialInterval = 10;
  static const int expirationInterstitialInterval = 5;
  static const int warrantyInterstitialInterval = 5;
  static const bool enableFamilyCreationInterstitial = false;
  /// Legacy unverified `families.isAdFree` client fallback is permanently disabled
  /// so client-writable legacy flags cannot unlock PRO without server verification.
  static const bool enableLegacyFamilyAdFreeFallback = false;
}
