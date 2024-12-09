import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/agentlib/backend/utils/custom_snackbar.dart';
import 'package:qrpay/agentlib/routes/routes.dart';
import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';
import 'package:qrpay/agentlib/utils/responsive_layout.dart';
import 'package:qrpay/agentlib/widgets/appbar/appbar_widget.dart';

import 'package:qrpay/agentlib/controller/app_settings/app_settings_controller.dart';
import 'package:qrpay/agentlib/controller/categories/money_exchange/money_exchange_controller.dart';
import 'package:qrpay/agentlib/widgets/inputs/exchange_money_input.dart';
import 'package:qrpay/agentlib/widgets/others/limit_widget.dart';

class ExchangeMoneyScreen extends StatelessWidget {
  ExchangeMoneyScreen({super.key});

  final controller = Get.put(MoneyExchangeController());
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: Strings.moneyExchange),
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
      padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSize * 0.9),
      physics: const BouncingScrollPhysics(),
      children: [
        _inputWidget(context),
        Obx(
          () {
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
            return LimitWidget(
              fee:
                  '${controller.totalFee.value.toStringAsFixed(controller.isCrypto.value ? cryptoPrecision : fiatPrecision)} ${controller.selectFromWallet.value!.currency.code}',
              limit:
                  '${controller.limitMin.value.toStringAsFixed(controller.isCrypto.value ? cryptoPrecision : fiatPrecision)} - ${controller.limitMax.value.toStringAsFixed(controller.isCrypto.value ? cryptoPrecision : fiatPrecision)} ${controller.selectFromWallet.value!.currency.code}',
            );
          },
        ),
        _buttonWidget(context),
      ],
    );
  }

  _inputWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 1.6),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            ExchangeMoneyInputWithDropdown(
              controller: controller.exchangeFromAmountController,
              hint: Strings.enterAmount,
              label: Strings.exchangeFrom,
              selectWallet: controller.selectFromWallet,
              isFirst: true,
            ),
            verticalSpace(Dimensions.heightSize),
            ExchangeMoneyInputWithDropdown(
              controller: controller.exchangeToAmountController,
              hint: Strings.zero00,
              label: Strings.exchangeTo,
              selectWallet: controller.selectToWallet,
            ),
          ],
        ),
      ),
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: Dimensions.marginSizeVertical * 4,
        bottom: Dimensions.marginSizeVertical,
      ),
      child: Obx(
        () => controller.isMoneyExchangeLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
                title: Strings.moneyExchange,
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    if (controller.limitMin.value <=
                            double.parse(
                                controller.exchangeFromAmountController.text) &&
                        controller.limitMax.value >=
                            double.parse(
                                controller.exchangeFromAmountController.text)) {
                      Get.toNamed(Routes.exchangeMoneyPreviewScreen);
                    } else {
                      CustomSnackBar.error(Strings.pleaseFollowTheLimit);
                    }
                  }
                },
              ),
      ),
    );
  }
}
