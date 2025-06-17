import 'package:qrpay/merchantlib/routes/route_pages.dart';

class Routes {
  // Page List
  static var list = RoutePageList.list;

  // Route Names
  //!auth
  static const String splashScreen = '/merchantsplashScreen';
  static const String unsupportedCountryScreen = '/merchantsplashScreen2';
  static const String exampleScreen = '/merchantexampleScreen';
  static const String onboardScreen = '/merchantonboardScreen';

  // /merchant/merchant
   static const String biometricScreen = '/merchantbiometricScreen';
  static const String signInScreen = '/merchantsignInScreen';
  static const String resetOtpScreen = '/merchantresetOtpScreen';
  static const String resetPasswordScreen = '/merchantresetPasswordScreen';
  static const String emailOtpScreen = '/merchantemailOtpScreen';
  static const String registrationScreen = '/merchantregistrationScreen';

  static const String fingerprintScreen = '/merchantfingerprintScreen';
  static const String kycFromScreen = '/merchantkycFromScreen';
  static const String waitForApprovalScreen = '/merchantwaitForApprovalScreen';

  // /merchant/merchant!dashboard
  static const String bottomNavBarScreen = '/merchantbottomNavBarScreen';
  static const String dashboardScreen = '/merchantdashboardScreen';
  static const String qRCodeScreen = '/merchantqRCodeScreen';
  static const String notificationScreen = '/merchantnotificationScreen';

  // /merchant/merchant!categories
  static const String moneyTransferScreen = '/merchantmoneyTransferScreen';
  static const String sendMoneyPreviewScreen = '/merchantsendMoneyPreviewScreen';
  static const String moneyReceiveScreen = '/merchantmoneyReceiveScreen';
  static const String remittanceScreen = '/merchantremittanceScreen';
  static const String remittancePreviewScreen = '/merchantremittancePreviewScreen';
  static const String addRecipientScreen = '/merchantaddRecipientScreen';
  static const String editRecipientScreen = '/merchanteditRecipientScreen';

  static const String makePaymentScreen = '/merchantmakePaymentScreen';
  static const String makePaymentPreviewScreen = '/merchantmakePaymentPreviewScreen';
  static const String makePaymentQRCodeScreen = '/merchantmakePaymentQRCodeScreen';

  // /merchant/merchant virtual card
  static const String virtualCardScreen = '/merchantvirtualCardScreen';
  static const String cardDetailsScreen = '/merchantcardDetailsScreen';
  static const String addFundScreen = '/merchantaddFundScreen';
  static const String buyCardScreen = '/merchantbuyCard';
  static const String addFundPreviewScreen = '/merchantaddFundPreviewScreen';
  static const String transactionHistoryScreen = '/merchanttransactionHistoryScreen';

  // /merchant/merchantdeposit profile
  static const String billPayScreen = '/merchantbillPayScreen';
  static const String billPayPreviewScreen = '/merchantbillPayPreviewScreen';
  static const String addMoneyScreen = '/merchantdepositScreen';
  static const String depositPreviewScreen = '/merchantdepositPreviewScreen';
  static const String mobileToUpScreen = '/merchantmobileTopUpScreen';
  static const String mobilePreviewScreen = '/merchantmobilePreviewScreen';
  static const String withdrawScreen = '/merchantwithdrawScreen';
  static const String withdrawPreviewScreen = '/merchantwithdrawPreviewScreen';

  // /merchant/merchant! drawer screens
  static const String settingScreen = '/merchantsettingScreen';
  static const String helpCenterScreen = '/merchanthelpCenterScreen';
  static const String aboutUsScreen = '/merchantaboutUsScreen';
  static const String privacyScreen = '/merchantprivacyScreen';
  static const String changePasswordScreen = '/merchantchangePasswordScreen';
  static const String mobileLogScreen = '/merchantmobileLogScreen';
  static const String billPaymentLogScreen = '/merchantbillPaymentLogScreen';
  static const String giftCardLogScreen = '/merchantgiftCardLogScreen';
  static const String transactionLogScreen = '/merchanttransactionLogScreen';
  static const String saveRecipientScreen = '/merchantsaveRecipientScreen';

  // /merchant/merchant!profile
  static const String myWalletScreen = '/merchantmyWalletScreen';
  static const String profileScreen = '/merchantprofileScreen';

  static const String buyGiftCardDetailsScreen = '/merchantbuyGiftCardDetailsScreen';
  static const String enable2FaScreen = '/merchantenable2FaScreen';
  static const String otp2FaScreen = '/merchantotp2FaScreen';
  static const String buyCardPreviewScreen = '/merchantbuyCardPreviewScreen';
  static const String updateProfileScreen = '/merchantupdateProfileScreen';
  static const String updateKycScreen = '/merchantupdateKycScreen';
  static const String paypalWebPaymentScreen = '/merchantwebPaymentScreen';
  static const String flutterWaveWebPaymentScreen = '/merchantwebPaymentScreen2';
  static const String sendMoneyStripeAnimatedScreen =
      '/merchantsendMoneyStripeAnimatedScreen';
  static const String sendMoneyManualPaymentScreen =
      '/merchantsendMoneyManualPaymentScreen';

  static const String withdrawManualPaymentScreen =
      '/merchantmoneyOutManualPaymentScreen';

  static const String withdrawFlutterwaveScreen = '/merchantwithdrawFlutterwaveScreen';

  static const String emailVerificationScreen = '/merchantsmsVerificationScreen';
  static const String aPIKeyScreen = '/merchantaPIKeyScreen';
  static const String gatewaySettingsScreen = '/merchantgatewaySettingsScreen';

  // /merchant/merchant Paylink
  static const String paymentLogScreen = '/merchantpaymentLogScreen';
  static const String paymentsEditScreen = '/merchantpaymentsEditScreen';
  static const String paymentsScreen = '/merchantpaymentsScreen';
  static const String requestMoneyScreen = '/merchantrequestMoneyScreen';
  static const String requestMoneyPreviewScreen = '/merchantrequestMoneyPreviewScreen';
  static const String requestMoneyQRCodeScreen = '/merchantrequestMoneyQRCodeScreen';
  static const String requestMoneyLogScreen = '/merchantrequestMoneyLogScreen';

  // /merchant/merchant Exchange Money
  static const String exchangeMoneyPreviewScreen =
      '/merchantexchangeMoneyPreviewScreen';
  static const String exchangeMoneyScreen = '/merchantexchangeMoneyScreen';

  // /merchant/merchant/merchant wallets
  static const String walletsScreen = '/merchantwalletsScreen';
}
