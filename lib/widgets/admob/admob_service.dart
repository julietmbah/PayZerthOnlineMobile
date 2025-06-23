import 'dart:io';

class AdmobService {
  //TEST Admob Credentials
  //BannerAd
  static String get bannerAdUnitId {
    if (Platform.isAndroid) {
      return "ca-app-pub-4882420821319352/2790749293"; // LIVE Credential
    }
    if (Platform.isIOS) {
      return "ca-app-pub-4882420821319352/8363667561"; // LIVE Credential
    } else {
      return "";
    }
  }

  //nativeAd
  static String get nativeAdUnitId {
    if (Platform.isAndroid) {
      return "ca-app-pub-4882420821319352/4352270368"; // LIVE Credential
    }
    if (Platform.isIOS) {
      return "ca-app-pub-4882420821319352/8894134696"; // LIVE Credential
    } else {
      return "";
    }
  }

  //interstitialAd
  static String get interstitialAdUnitId {
    if (Platform.isAndroid) {
      return "ca-app-pub-4882420821319352/4275140401"; // LIVE Credential
    }
    if (Platform.isIOS) {
      return "ca-app-pub-4882420821319352/4645550880"; // LIVE Credential
    } else {
      return "";
    }
  }
}
