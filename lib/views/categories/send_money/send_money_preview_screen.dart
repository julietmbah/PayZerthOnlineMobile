// ignore_for_file: use_build_context_synchronously

import 'dart:math';

import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/views/categories/pdf/pdf_receipt_service.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/widgets/others/preview/amount_preview_widget.dart';
import 'package:qrpay/widgets/others/preview/information_amount_widget.dart';

import '../../../backend/local_storage/local_storage.dart';
import '../../../controller/categories/send_money/send_money_controller.dart';
import '../../../routes/routes.dart';
import '../../../utils/basic_screen_imports.dart';
import '../../../widgets/others/congratulation_widget.dart';
import '../../../widgets/text_labels/title_heading5_widget.dart';

class SendMoneyPreviewScreen extends StatelessWidget {
  SendMoneyPreviewScreen({super.key});

  final controller = Get.put(SendMoneyController());

  PdfReceiptService receiptService = PdfReceiptService();

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: Strings.preview),
        body: _bodyWidget(context),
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
        _buttonWidget(context),
      ],
    );
  }

  _amountWidget(BuildContext context) {
    int precision = controller.selectSenderWallet.value!.currency.type == 'FIAT'
        ? LocalStorages.getFiatPrecision()
        : LocalStorages.getCryptoPrecision();
    return previewAmount(
        amount:
            '${double.parse(controller.senderAmountController.text).toStringAsFixed(precision)} ${controller.selectSenderWallet.value!.currency.code}');
  }

  _amountInformationWidget(BuildContext context) {
    var senderCurrency = controller.selectSenderWallet.value!.currency;
    var receiverCurrency = controller.selectReceiverWallet.value!.currency;
    int precision = controller.selectSenderWallet.value!.currency.type == 'FIAT'
        ? LocalStorages.getFiatPrecision()
        : LocalStorages.getCryptoPrecision();
    return amountInformationWidget(
      children: Column(
        children: [
          _rowWidget(
            title: Strings.sendingWallet,
            subTitle: "${senderCurrency.code} ",
          ),
          _rowWidget(
            title: Strings.receivingWallet,
            subTitle: "${receiverCurrency.code} ",
          ),
          _rowWidget(
            title: Strings.exchangeRate,
            subTitle:
                "1 ${senderCurrency.code} = ${(receiverCurrency.rate / senderCurrency.rate).toStringAsFixed(precision)} ${receiverCurrency.code}",
          ),
        ],
      ),
      information: Strings.amountInformation,
      enterAmount: Strings.enterAmount,
      enterAmountRow:
          '${double.parse(controller.senderAmountController.text).toStringAsFixed(precision)} ${controller.selectSenderWallet.value!.currency.code}',
      fee: Strings.transferFee,
      feeRow:
          '${controller.totalFee.value.toStringAsFixed(precision)} ${controller.selectSenderWallet.value!.currency.code}',
      received: Strings.recipientReceived,
      receivedRow:
          '${double.parse(controller.receiverAmountController.text).toStringAsFixed(precision)} ${controller.selectReceiverWallet.value!.currency.code}',
      total: Strings.totalPayable,
      totalRow:
          '${(double.parse(controller.senderAmountController.text.isNotEmpty ? controller.senderAmountController.text : '0.0') + controller.totalFee.value).toStringAsFixed(precision)} ${controller.selectSenderWallet.value!.currency.code}',
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: Dimensions.marginSizeVertical * 2,
      ),
      child: Obx(
        () => controller.isSendMoneyLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
                title: Strings.confirm,
                onPressed: () {
                  controller.sendMoneyProcess(context).then(
                        (value) => StatusScreen.show(
                          context: context,
                          subTitle: Strings.yourmoneySenSuccess,
                          onPressed: () {
                            Get.offAllNamed(Routes.bottomNavBarScreen);
                            // Get.offAllNamed(Routes.bottomNavBarScreen);
                          },
                          showrecept: true,
                          download: () async {
                            final receipt =
                                await receiptService.downloadSendReceipt(
                              controller.sendMoneyModel,
                              controller.senderAmountController.text,
                              controller.remarkController.text,
                              controller.copyInputController.text,
                            );
                            receiptService.saveReceipt(
                                'ZerthPay_${(Random().nextDouble() / 35).toStringAsFixed(7)}',
                                receipt);
                          },
                        ),
                      );
                },
              ),
      ),
    );
  }

  _rowWidget({required String title, required String subTitle}) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: mainSpaceBet,
          children: [
            TitleHeading4Widget(
              text: title,
              color: Get.isDarkMode
                  ? CustomColor.primaryDarkTextColor.withOpacity(0.6)
                  : CustomColor.primaryLightColor.withOpacity(
                      0.4,
                    ),
            ),
            TitleHeading5Widget(
              text: subTitle,
              color: Get.isDarkMode
                  ? CustomColor.primaryDarkTextColor.withOpacity(0.6)
                  : CustomColor.primaryLightColor.withOpacity(
                      0.6,
                    ),
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
        verticalSpace(Dimensions.heightSize * 0.7),
      ],
    );
  }
}
