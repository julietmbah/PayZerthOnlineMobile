import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/agentlib/utils/dimensions.dart';
import 'package:qrpay/agentlib/utils/responsive_layout.dart';
import 'package:qrpay/agentlib/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/agentlib/widgets/buttons/primary_button.dart';
import 'package:qrpay/agentlib/widgets/others/preview/amount_preview_widget.dart';
import 'package:qrpay/agentlib/widgets/others/preview/information_amount_widget.dart';
import 'package:qrpay/agentlib/widgets/others/preview/recipient_preview_widget.dart';

import 'package:qrpay/agentlib/backend/local_storage/local_storage.dart';
import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/agentlib/controller/categories/remittance/remitance_controller.dart';
import 'package:qrpay/agentlib/language/english.dart';

class RemittancePreviewScreen extends StatelessWidget {
  RemittancePreviewScreen({super.key});

  final controller = Get.put(RemittanceController());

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
        _recipientWidget(context),
        _amountInformationWidget(context),
        _buttonWidget(context),
      ],
    );
  }

  _amountWidget(BuildContext context) {
    return previewAmount(
        amount:
            "${controller.amountController.text} ${controller.selectedSendingCountryCode.value}");
  }

  _recipientWidget(BuildContext context) {
    return previewRecipient(
      recipient: Strings.recipientInformation,
      name: controller.selectedRecipient.value,
      nameRow: controller.selectedMethod.value,
      subTitle: "",
      subTitleRow: "",
    );
  }

  _amountInformationWidget(BuildContext context) {
    int precision = !controller.isCrypto.value
        ? LocalStorage.getFiatPrecision()
        : LocalStorage.getCryptoPrecision();
    var data = controller.remittanceInfoModel.data.remittanceCharge;
    double amount = double.parse(controller.amountController.text);
    double cardChare = double.parse(data.fixedCharge.toString());
    double percentCharge = (amount / 100) * data.percentCharge;
    double totalPayable = amount + (cardChare + percentCharge);
    return amountInformationWidget(
      information: Strings.amountInformation,
      enterAmount: Strings.enterAmount,
      enterAmountRow:
          "${amount.toString()} ${controller.selectedSendingCountryCode.value}",
      fee: Strings.transferFee,
      feeRow:
          "${controller.totalFee.value.toStringAsFixed(precision)} ${controller.selectedSendingCountryCode.value}",
      received: Strings.recipientReceived,
      receivedRow:
          "${controller.recipientGetController.text.toString()} ${controller.selectedReceivingCountryCode.value} ",
      total: Strings.totalPayable,
      totalRow:
          "${totalPayable.toString()} ${controller.selectedSendingCountryCode.value}",
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: Dimensions.marginSizeVertical * 2,
      ),
      child: Obx(
        () => controller.isRemittanceConfirm
            ? const CustomLoadingAPI()
            : PrimaryButton(
                title: Strings.confirm,
                onPressed: () {
                  controller.remittanceConfirmProcess(context);
                },
              ),
      ),
    );
  }
}
