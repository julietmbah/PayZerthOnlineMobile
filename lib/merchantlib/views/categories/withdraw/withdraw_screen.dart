import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/merchantlib/utils/responsive_layout.dart';
import 'package:qrpay/merchantlib/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/merchantlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/merchantlib/controller/categories/withdraw_controller/withdraw_controller.dart';
import 'package:qrpay/merchantlib/utils/strings.dart';
import 'package:qrpay/merchantlib/widgets/others/customInput_widget.dart/withdraw_keyboard_widget.dart';

class WithdrawScreen extends StatelessWidget {
  WithdrawScreen({super.key});

  final controller = Get.put(WithdrawController());

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: Strings.withdraw),
        body: Obx(
          () => controller.isLoading
              ? const CustomLoadingAPI()
              : _bodyWidget(context),
        ),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        WithdrawKeyboardWidget(
          isLoading: controller.isInsertLoading.obs,
          buttonText: Strings.withdraw,
          onTap: () {
            debugPrint(controller.selectedCurrencyAlias.value);
            if (controller.amountTextController.text.isNotEmpty) {
              if (controller.selectedCurrencyType.value.contains("AUTOMATIC")) {
                if (controller.selectedCurrencyAlias.value
                    .contains('flutterwave')) {
                  controller.automaticPaymentFlutterwaveInsertProcess();
                }
              } else {
                controller.manualPaymentGetGatewaysProcess();
              }
            }
          },
        ),
      ],
    );
  }
}
