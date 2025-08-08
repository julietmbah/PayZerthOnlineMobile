import 'package:qrpay/extentions/custom_extentions.dart';

class SafehavenApiEndpoint {
  // static const String mainDomain = "https://web.paystreet.ng";
  static const String mainDomain = "https://pay.zerth.online";
  static const String baseUrl = "$mainDomain/api";

  // vrtual account
  static String ngnVirtualAccountUrl = '/user/virtual-account'.addBaseURl();
  static String createNgnVirtualAccountUrl =
      '/user/virtual-account/create'.addBaseURl();
  static String initiateNgnVirtualAccount =
      '/user/virtual-account/initiate-create'.addBaseURl();

  //! send money
  static String addMoneyInsertURL = '/user/add-money/submit-data'.addBaseURl();
  static String sendMoneyBansURL = '/user/bank-transfer'.addBaseURl();
  static String sendMoneyeConfirmAccountURL =
      '/user/bank-transfer/confirm-user-account'.addBaseURl();
  static String sendMoneyURL = '/user/bank-transfer/transfer'.addBaseURl();

  //wthdraw
  static String withdrawURL = '/user/withdraw/insert'.addBaseURl();

  //bllpay
  static String billPayCountryURL = '/user/bill-pay'.addBaseURl();
  static String billPayBillerURL =
      '/user/bill-pay/electricity/nigerian-electricity'.addBaseURl();
  static String billPayVerifyMeterURL =
      '/user/bill-pay/electricity/verify-meter-number'.addBaseURl();
  static String billPayElectricURL =
      '/user/bill-pay/electricity/pay-utility'.addBaseURl();
  static String billAllDataInfoURL = '/user/bill-pay/data'.addBaseURl();
  static String billPayDataSelectURL =
      '/user/bill-pay/data/select-bundle'.addBaseURl();
  static String billPayDataURL =
      '/user/bill-pay/data/purchase-bundle'.addBaseURl();
  static String billPayTVInfoURL = '/user/bill-pay/tv'.addBaseURl();
  static String billPayTvSelectURL =
      '/user/bill-pay/tv/tv-packages'.addBaseURl();
  static String billPayTVVerifyURL =
      '/user/bill-pay/tv/verify-card-number'.addBaseURl();
  static String billPayTVURL =
      '/user/bill-pay/tv/suscribe-tv-bundle'.addBaseURl();

  //topup
  static String topupInfoURL = '/user/mobile-topup/automatic-ngn'.addBaseURl();
  static String topupConfirmedURL =
      '/user/mobile-topup/automatic-ngn/buy-airtime-safe'.addBaseURl();
}
