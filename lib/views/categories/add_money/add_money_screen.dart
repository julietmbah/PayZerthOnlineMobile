import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/controller/categories/deposit/deposti_controller.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';

import '../../../language/english.dart';
import '../../../widgets/others/customInput_widget.dart/deposit_keyboard.dart';

class DepositScreen extends StatelessWidget {
  DepositScreen({super.key});

  final controller = Get.put(DepositController());

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: Strings.addMoney),
        body: Obx(
          () => controller.isLoading
              ? const CustomLoadingAPI()
              : _bodyWidget(context),
        ),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return CustomAmountWidget(
      isLoading: controller.isInsertLoading.obs,
      buttonText: Strings.addMoney,
      onTap: () {
        debugPrint('=== DEPOSIT BUTTON TAPPED ===');
        debugPrint('Selected Currency Alias: ${controller.selectedCurrencyAlias.value}');
        debugPrint('Selected Currency Type: ${controller.selectedCurrencyType.value}');
        debugPrint('Amount: ${controller.amountTextController.text}');
        
        if (controller.selectedCurrencyType.value.contains("AUTOMATIC")) {
          debugPrint('Processing AUTOMATIC payment type');
          
          if (controller.selectedCurrencyAlias.value.contains('paypal')) {
            debugPrint('Triggering PayPal process');
            controller.addMoneyPaypalInsertProcess();
          } else if (controller.selectedCurrencyAlias.value.contains('flutterwave')) {
            debugPrint('Triggering FlutterWave process');
            controller.addMoneyFlutterWaveInsertProcess();
          } else if (controller.selectedCurrencyAlias.value.contains('stripe')) {
            debugPrint('Triggering Stripe process');
            controller.addMoneyStripeInsertProcess();
          } else if (controller.selectedCurrencyAlias.value.contains('razorpay')) {
            debugPrint('Triggering RazorPay process');
            controller.addMoneyRazorPayInsertProcess();
          } else if (controller.selectedCurrencyAlias.value.contains('pagadito')) {
            debugPrint('Triggering Pagadito process');
            controller.addMoneyPagaditoInsertProcess();
          } else if (controller.selectedCurrencyAlias.value.contains('ssl')) {
            debugPrint('Triggering SSL process');
            controller.addMoneySslInsertProcess();
          } else if (controller.selectedCurrencyAlias.value.contains('coingate')) {
            debugPrint('Triggering CoinGate process');
            controller.addMoneyCoinGateInsertProcess();
          } else if (controller.selectedCurrencyAlias.value.contains('perfect-money')) {
            debugPrint('Triggering Perfect Money process');
            controller.addMoneyPerfectMoneyInsertProcess();
          } else if (controller.selectedCurrencyAlias.value.contains('tatum')) {
            debugPrint('Triggering Tatum process');
            controller.tatumProcess();
          } else if (controller.selectedCurrencyAlias.value.contains('zerth')) {
            debugPrint('Triggering Zerth SafeHaven process');
            controller.addMoneySafeHavenInsertProcess();
          } else if (controller.selectedCurrencyAlias.value.contains('safehaven') || controller.selectedCurrencyAlias.value.contains('safe-haven')) {
            debugPrint('Triggering SafeHaven process');
            controller.addMoneySafeHavenInsertProcess();
          } else if (controller.selectedCurrencyAlias.value.contains('paystack')) {
            debugPrint('Triggering PayStack process');
            controller.addMoneyPayStackInsertProcess();
          } else {
            debugPrint('No matching payment method found for: ${controller.selectedCurrencyAlias.value}');
          }
        } else if (controller.selectedCurrencyType.value.contains('MANUAL')) {
          debugPrint('Processing MANUAL payment type');
          controller.manualPaymentGetGatewaysProcess();
        } else {
          debugPrint('Unknown payment type: ${controller.selectedCurrencyType.value}');
        }
        
        debugPrint('=== END DEPOSIT BUTTON TAP ===');
      },
    );
  }
}
