import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/agentlib/utils/responsive_layout.dart';
import 'package:qrpay/agentlib/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/agentlib/widgets/others/preview/amount_preview_widget.dart';
import 'package:qrpay/agentlib/widgets/others/preview/information_amount_widget.dart';

import 'package:qrpay/agentlib/controller/app_settings/app_settings_controller.dart';
import 'package:qrpay/agentlib/controller/categories/money_exchange/money_exchange_controller.dart';
import 'package:qrpay/agentlib/routes/routes.dart';
import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';
import 'package:qrpay/agentlib/widgets/others/congratulation_widget.dart';

class ExchangeMoneyPreviewScreen extends StatelessWidget {
  ExchangeMoneyPreviewScreen({super.key});

  final controller = Get.put(MoneyExchangeController());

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
    return previewAmount(
        amount:
            '${controller.exchangeFromAmountController.text} ${controller.selectFromWallet.value!.currency.code}');
  }

  _amountInformationWidget(BuildContext context) {
    var senderCurrency = controller.selectFromWallet.value!.currency;
    var receiverCurrency = controller.selectToWallet.value!.currency;
    int cryptoPrecision = Get.find<AgentAppSettingsController>()
        .appSettingsModel
        .data
        .appSettings
        .agent
        .basicSettings
        .cryptoPrecisionValue;
    int fiatPrecision = Get.find<AgentAppSettingsController>()
        .appSettingsModel
        .data
        .appSettings
        .agent
        .basicSettings
        .fiatPrecisionValue;
    return amountInformationWidget(
      children: Column(
        children: [
          _rowWidget(
            title: Strings.fromWallet,
            subTitle: senderCurrency.code,
          ),
          _rowWidget(
            title: Strings.toWallet,
            subTitle: receiverCurrency.code,
          ),
        ],
      ),
      information: Strings.amountInformation,
      enterAmount: Strings.totalExchangeAmount,
      enterAmountRow:
          '${controller.exchangeFromAmountController.text} ${controller.selectFromWallet.value!.currency.code}',
      fee: Strings.totalCharge,
      feeRow:
          '${controller.totalFee.value.toStringAsFixed(controller.isCrypto.value ? cryptoPrecision : fiatPrecision)} ${controller.selectFromWallet.value!.currency.code}',
      received: Strings.convertedAmount,
      receivedRow:
          '${controller.exchangeToAmountController.text} ${controller.selectToWallet.value!.currency.code}',
      total: Strings.totalPayable,
      totalRow:
          '${(double.parse(controller.exchangeFromAmountController.text.isNotEmpty ? controller.exchangeFromAmountController.text : '0.0') + controller.totalFee.value).toStringAsFixed(controller.isCrypto.value ? cryptoPrecision : fiatPrecision)} ${controller.selectFromWallet.value!.currency.code}',
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: Dimensions.marginSizeVertical * 2,
      ),
      child: Obx(
        () => controller.isMoneyExchangeLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
                title: Strings.confirm,
                onPressed: () {
                  controller.moneyExchangeProcess(context).then(
                        (value) => StatusScreen.show(
                          // ignore: use_build_context_synchronously
                          context: context,
                          subTitle: value.message.success.first,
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
            TitleHeading3Widget(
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
