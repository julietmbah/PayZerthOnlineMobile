import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/agentlib/utils/dimensions.dart';
import 'package:qrpay/agentlib/utils/responsive_layout.dart';
import 'package:qrpay/agentlib/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/agentlib/widgets/buttons/primary_button.dart';
import 'package:qrpay/agentlib/widgets/others/preview/amount_preview_widget.dart';
import 'package:qrpay/agentlib/widgets/others/preview/information_amount_widget.dart';

import 'package:qrpay/agentlib/backend/local_storage/local_storage.dart';
import 'package:qrpay/agentlib/controller/categories/money_in/money_in_controller.dart';
import 'package:qrpay/agentlib/language/english.dart';
import 'package:qrpay/agentlib/routes/routes.dart';
import 'package:qrpay/agentlib/widgets/others/congratulation_widget.dart';

class MoneyInPreviewScreen extends StatelessWidget {
  MoneyInPreviewScreen({super.key});

  final controller = Get.put(MoneyInController());

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: Strings.preview),
        body: _bodyWidget(context),
        bottomNavigationBar: _buttonWidget(context),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSize * 0.8),
      physics: const BouncingScrollPhysics(),
      children: [
        _amountWidget(context),
        _amountInformationWidget(context),
      ],
    );
  }

  _amountWidget(BuildContext context) {
    return previewAmount(
        amount:
            '${controller.senderAmountController.text} ${controller.selectSenderWallet.value?.currency.code}');
  }

  _amountInformationWidget(BuildContext context) {
    int precision = controller.selectSenderWallet.value!.currency.type == 'FIAT'
        ? LocalStorage.getFiatPrecision()
        : LocalStorage.getCryptoPrecision();
    return amountInformationWidget(
      information: Strings.amountInformation,
      enterAmount: Strings.enterAmount,
      enterAmountRow:
          '${controller.senderAmountController.text} ${controller.selectSenderWallet.value?.currency.code}',
      fee: Strings.transferFee,
      feeRow:
          '${controller.totalFee.value.toStringAsFixed(precision)} ${controller.selectSenderWallet.value?.currency.code}',
      received: Strings.recipientReceived,
      receivedRow:
          '${controller.receiverAmountController.text} ${controller.selectReceiverWallet.value?.currency.code}',
      total: Strings.totalPayable,
      totalRow:
          '${(double.parse(controller.senderAmountController.text.isNotEmpty ? controller.senderAmountController.text : '0.0') + controller.totalFee.value)} ${controller.selectSenderWallet.value?.currency.code}',
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: Dimensions.marginSizeVertical,
        horizontal: Dimensions.marginSizeVertical * 0.8,
      ),
      child: Obx(
        () => controller.isMoneyInLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
                title: Strings.confirm,
                onPressed: () {
                  controller.moneyInProcess().then(
                        (value) => StatusScreen.show(
                          // ignore: use_build_context_synchronously
                          context: context,
                          subTitle: Strings.yourmoneySenSuccess.tr,
                          onPressed: () {
                            Get.offAllNamed(Routes.bottomNavBarScreen);
                          },
                        ),
                      );
                },
              ),
      ),
    );
  }
}
