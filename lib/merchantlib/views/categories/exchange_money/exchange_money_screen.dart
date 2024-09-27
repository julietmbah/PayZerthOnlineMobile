import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/merchantlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/merchantlib/routes/routes.dart';
import 'package:qrpay/merchantlib/utils/responsive_layout.dart';
import 'package:qrpay/merchantlib/widgets/appbar/appbar_widget.dart';

import 'package:qrpay/merchantlib/controller/categories/money_exchange/money_exchange_controller.dart';
import 'package:qrpay/merchantlib/utils/dimensions.dart';
import 'package:qrpay/merchantlib/utils/size.dart';
import 'package:qrpay/merchantlib/utils/strings.dart';
import 'package:qrpay/merchantlib/widgets/buttons/primary_button.dart';
import 'package:qrpay/merchantlib/widgets/inputs/exchange_money_input.dart';
import 'package:qrpay/merchantlib/widgets/others/limit_widget.dart';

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
            return LimitWidget(
              fee:
                  '${controller.totalFee.value.toStringAsFixed(4)} ${controller.selectFromWallet.value!.currency.code}',
              limit:
                  '${controller.limitMin.value.toStringAsFixed(2)} - ${controller.limitMax.value.toStringAsFixed(2)} ${controller.selectFromWallet.value!.currency.code}',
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
            ),
            verticalSpace(Dimensions.heightSize),
            ExchangeMoneyInputWithDropdown(
              controller: controller.exchangeToAmountController,
              hint: Strings.zero,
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
                    Get.toNamed(Routes.exchangeMoneyPreviewScreen);
                  }
                },
              ),
      ),
    );
  }
}
