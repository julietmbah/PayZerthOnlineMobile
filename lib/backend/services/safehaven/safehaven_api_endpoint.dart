import 'package:qrpay/extentions/custom_extentions.dart';

class SafehavenApiEndpoint {
  static const String mainDomain = "https://pay.zerth.online";
  static const String baseUrl = "$mainDomain/api";


  // vrtual account
  static String ngnVirtualAccountUrl = '/user/virtual-account'.addBaseURl();
  static String createNgnVirtualAccountUrl = '/user/virtual-account/create'.addBaseURl();

  //! send money
  static String sendMoneyInsertURL = '/user/add-money/submit-data'.addBaseURl();
  static String sendMoneyStripeConfirmURL = '/user/add-money/stripe/payment/confirm'.addBaseURl();
  static String sendMoneyManualConfirmURL = '/user/add-money/manual/payment/confirmed'.addBaseURl();

  static String billPayCountryURL = '/user/bill-pay'.addBaseURl();
  static String billPayBillerURL = '/user/bill-pay/electricity/nigerian-electricity'.addBaseURl();
  static String billPayVerifyMeterURL = '/user/bill-pay/electricity/verify-meter-number'.addBaseURl();
  static String billPayElectricURL = '/user/bill-pay/electricity/pay-utility'.addBaseURl();
  static String billAllDataInfoURL = '/user/bill-pay/data'.addBaseURl();
  static String billPayDataSelectURL = '/user/bill-pay/data/select-bundle'.addBaseURl();
  static String billPayDataURL = '/user/bill-pay/data/purchase-bundle'.addBaseURl();
  static String billPayTVInfoURL = '/user/bill-pay/tv'.addBaseURl();
  static String billPayTvSelectURL = '/user/bill-pay/tv/tv-packages'.addBaseURl();
  static String billPayTVVerifyURL = '/user/bill-pay/tv/verify-card-number'.addBaseURl();
  static String billPayTVURL = '/user/bill-pay/tv/suscribe-tv-bundle'.addBaseURl();

  static String topupInfoURL = '/user/mobile-topup/automatic-ngn'.addBaseURl();
  static String topupConfirmedURL = '/user/mobile-topup/automatic-ngn/buy-airtime-safe'.addBaseURl();


}
