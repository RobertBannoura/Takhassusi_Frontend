/// Ads Service for managing banner and rewarded ads
/// This is structured for easy integration with Google Mobile Ads
/// or any other ad provider

class AdsService {
  static final AdsService _instance = AdsService._internal();

  factory AdsService() {
    return _instance;
  }

  AdsService._internal();

  // Ad Unit IDs (Replace with your actual ad unit IDs)
  static const String bannerAdUnitId = 'ca-app-pub-xxxxxxxxxxxxxxxx/yyyyyyyyyy';
  static const String interstitialAdUnitId = 'ca-app-pub-xxxxxxxxxxxxxxxx/yyyyyyyyyy';
  static const String rewardedAdUnitId = 'ca-app-pub-xxxxxxxxxxxxxxxx/yyyyyyyyyy';

  // Flag to enable/disable ads for testing
  bool _adsEnabled = true;

  /// Initialize ads (call this in main.dart before runApp)
  Future<void> initialize() async {
    // TODO: Initialize Google Mobile Ads SDK
    // await MobileAds.instance.initialize();
  }

  /// Load banner ad
  void loadBannerAd({
    required Function(String) onAdLoaded,
    required Function(String) onAdFailedToLoad,
  }) {
    if (!_adsEnabled) return;

    // TODO: Implement banner ad loading
    // final bannerAd = BannerAd(
    //   adUnitId: bannerAdUnitId,
    //   size: AdSize.banner,
    //   request: const AdRequest(),
    //   listener: BannerAdListener(
    //     onAdLoaded: (ad) => onAdLoaded('Banner ad loaded'),
    //     onAdFailedToLoad: (ad, error) => onAdFailedToLoad(error.toString()),
    //   ),
    // );
    // bannerAd.load();
  }

  /// Load interstitial ad (full-screen ad)
  void loadInterstitialAd({
    required Function(String) onAdLoaded,
    required Function(String) onAdFailedToLoad,
  }) {
    if (!_adsEnabled) return;

    // TODO: Implement interstitial ad loading
  }

  /// Load rewarded ad
  void loadRewardedAd({
    required Function(String) onAdLoaded,
    required Function(String) onAdFailedToLoad,
  }) {
    if (!_adsEnabled) return;

    // TODO: Implement rewarded ad loading
  }

  /// Show interstitial ad (use when user navigates between sections)
  Future<void> showInterstitialAd() async {
    if (!_adsEnabled) return;

    // TODO: Show interstitial ad
    // if (_interstitialAd != null) {
    //   _interstitialAd!.show();
    // }
  }

  /// Show rewarded ad (use for special features or premium content)
  Future<void> showRewardedAd({
    required Function() onRewardEarned,
  }) async {
    if (!_adsEnabled) return;

    // TODO: Show rewarded ad and handle reward
  }

  /// Dispose ads
  void dispose() {
    // TODO: Dispose all ads
  }

  /// Enable/Disable ads (useful for development)
  void setAdsEnabled(bool enabled) {
    _adsEnabled = enabled;
  }

  /// Check if ads are enabled
  bool get isAdsEnabled => _adsEnabled;
}

/// Configuration for ads placement
class AdPlacement {
  /// Banner ads appear at bottom of screens
  static const String banner = 'banner';

  /// Interstitial ads appear when navigating between major sections
  /// (e.g., Home -> Universities, Majors -> Favorites)
  static const String navigationInterstitial = 'interstitial_navigation';

  /// Rewarded ads for advanced features (detailed comparisons, exports, etc.)
  static const String premiumFeature = 'rewarded_premium';

  /// Native ads embedded in lists
  static const String nativeInList = 'native_list';
}
