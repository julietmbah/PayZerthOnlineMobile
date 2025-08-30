import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/widgets/others/preview/amount_preview_widget.dart';
import 'package:qrpay/widgets/others/preview/information_amount_widget.dart';

import '../../../controller/categories/deposit/deposti_controller.dart';
import '../../../language/english.dart';
import '../../../utils/dimensions.dart';
import '../../../widgets/buttons/primary_button.dart';

class DepositPreviewScreen extends StatelessWidget {
  DepositPreviewScreen({super.key});

  final controller = Get.put(DepositController());

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
        mobileScaffold: Scaffold(
      appBar: const AppBarWidget(text: Strings.preview),
      body: _bodyWidget(context),
    ));
  }

  _bodyWidget(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSize * 0.8),
      physics: const BouncingScrollPhysics(),
      children: [
        _amountWidget(context),
        _amountInformationWidget(context),
        _buttonWidget(context),
      ],
    );
  }

  _amountWidget(BuildContext context) {
    return previewAmount(amount: controller.enteredAmount);
  }

  _amountInformationWidget(BuildContext context) {
    return amountInformationWidget(
      information: Strings.amountInformation,
      enterAmount: Strings.enterAmount,
      enterAmountRow: controller.enteredAmount,
      fee: Strings.totalFee,
      feeRow: controller.transferFeeAmount,
      received: Strings.received,
      receivedRow: controller.youWillGet,
      total: Strings.totalPayable,
      totalRow: controller.payableAmount,
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: Dimensions.marginSizeVertical * 2,
      ),
      child: PrimaryButton(
          title: Strings.confirm,
          onPressed: () {
            debugPrint('=== PREVIEW CONFIRM BUTTON TAPPED ===');
            debugPrint('Selected Currency Alias: ${controller.selectedCurrencyAlias.value}');
            debugPrint('Selected Currency Type: ${controller.selectedCurrencyType.value}');
            
            if (controller.selectedCurrencyType.value.contains("AUTOMATIC")) {
              debugPrint('Processing AUTOMATIC payment type in preview');
              
              if (controller.selectedCurrencyAlias.value.contains('paypal')) {
                debugPrint('Going to PayPal web payment screen');
                controller.goToWebPaymentViewScreen();
              } else if (controller.selectedCurrencyAlias.value.contains('flutterwave')) {
                debugPrint('Going to FlutterWave web payment screen');
                controller.goToWebFlutterWavePaymentViewScreen();
              } else if (controller.selectedCurrencyAlias.value.contains('stripe')) {
                debugPrint('Going to Stripe screen');
                controller.goToStripeScreen();
              } else if (controller.selectedCurrencyAlias.value.contains('razorpay')) {
                debugPrint('Going to RazorPay screen');
                controller.goToRazorPayScreen();
              } else if (controller.selectedCurrencyAlias.value.contains('pagadito')) {
                debugPrint('Going to Pagadito web payment screen');
                controller.goToPagaditoWebPaymentScreen();
              } else if (controller.selectedCurrencyAlias.value.contains('ssl')) {
                debugPrint('Going to SSL screen');
                controller.goToSslScreen();
              } else if (controller.selectedCurrencyAlias.value.contains('coingate')) {
                debugPrint('Going to CoinGate screen');
                controller.goToCoinGateScreen();
              } else if (controller.selectedCurrencyAlias.value.contains('perfect-money')) {
                debugPrint('Going to Perfect Money screen');
                controller.goToPerfectMoneyScreen();
              } else if (controller.selectedCurrencyAlias.value.contains('zerth')) {
                debugPrint('Going to Zerth SafeHaven web payment screen');
                controller.goToWebSafeHavenPaymentViewScreen();
              } else if (controller.selectedCurrencyAlias.value.contains('safehaven') || controller.selectedCurrencyAlias.value.contains('safe-haven')) {
                debugPrint('Going to SafeHaven web payment screen');
                controller.goToWebSafeHavenPaymentViewScreen();
              } else if (controller.selectedCurrencyAlias.value.contains('tatum')) {
                debugPrint('Going to Tatum screen');
                controller.goToTatumScreen();
              } else if (controller.selectedCurrencyAlias.value.contains('paystack')) {
                debugPrint('Going to PayStack screen');
                controller.gotoPaystackScreen();
              } else {
                debugPrint('No matching payment method found in preview for: ${controller.selectedCurrencyAlias.value}');
              }
            } else if (controller.selectedCurrencyType.value.contains("MANUAL")) {
              debugPrint('Going to manual payment screen');
              controller.goToManualSendMoneyManualScreen();
            } else {
              debugPrint('Unknown payment type in preview: ${controller.selectedCurrencyType.value}');
            }
            
            debugPrint('=== END PREVIEW CONFIRM BUTTON TAP ===');
          }),
    );
  }
}
