import 'dart:io';

class AdmobService {
  //TEST Admob Credentials
  //BannerAd
  static String get bannerAdUnitId {
    if (Platform.isAndroid) {
      return "ca-app-pub-3940256099942544/6300978111";
    }
    if (Platform.isIOS) {
      return "ca-app-pub-3940256099942544/2934735716";
    } else {
      return "";
    }
  }

  //nativeAd
  static String get nativeAdUnitId {
    if (Platform.isAndroid) {
      return "ca-app-pub-3940256099942544/2247696110";
    }
    if (Platform.isIOS) {
      return "ca-app-pub-3940256099942544/3986624511";
    } else {
      return "";
    }
  }

  //interstitialAd
  static String get interstitialAdUnitId {
    if (Platform.isAndroid) {
      return "ca-app-pub-3940256099942544/1033173712";
    }
    if (Platform.isIOS) {
      return "ca-app-pub-3940256099942544/4411468910";
    } else {
      return "";
    }
  }
}
