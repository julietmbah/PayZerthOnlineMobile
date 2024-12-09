import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/agentlib/controller/app_settings/app_settings_controller.dart';
import 'package:qrpay/agentlib/utils/dimensions.dart';
import 'package:qrpay/agentlib/utils/responsive_layout.dart';
import 'package:qrpay/agentlib/utils/size.dart';
import 'package:qrpay/agentlib/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/agentlib/widgets/buttons/primary_button.dart';
import 'package:qrpay/agentlib/widgets/dropdown/input_dropdown.dart';
import 'package:qrpay/agentlib/widgets/inputs/primary_input_filed.dart';
import 'package:qrpay/agentlib/widgets/others/limit_widget.dart';

import 'package:qrpay/agentlib/backend/model/wallet/wallets_model.dart';
import 'package:qrpay/agentlib/backend/utils/custom_snackbar.dart';
import 'package:qrpay/agentlib/controller/categories/bill_pay/bill_pay_controller.dart';
import 'package:qrpay/agentlib/language/english.dart';
import 'package:qrpay/agentlib/routes/routes.dart';
import 'package:qrpay/agentlib/utils/custom_color.dart';
import 'package:qrpay/agentlib/utils/custom_style.dart';
import 'package:qrpay/agentlib/widgets/dropdown/custom_input_drop_down.dart';
import 'package:qrpay/agentlib/widgets/inputs/primary_text_input_widget.dart';
import 'package:qrpay/agentlib/widgets/others/congratulation_widget.dart';
import 'package:qrpay/agentlib/widgets/text_labels/custom_title_heading_widget.dart';

class BillPayScreen extends StatelessWidget {
  BillPayScreen({super.key});

  final controller = Get.put(BillPayController());

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: Strings.billPay),
        body: Obx(() => controller.isLoading
            ? const CustomLoadingAPI()
            : _bodyWidget(context)),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        controller.getBillPayInfoData();
      },
      child: ListView(
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.marginSizeHorizontal,
        ),
        children: [
          _inputWidget(context),
          _buttonWidget(context),
        ],
      ),
    );
  }

  // Drop down input, bill number input ,and amount input
  _inputWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 1.5),
      child: Column(
        crossAxisAlignment: crossStart,
        children: [
          CustomTitleHeadingWidget(
            text: Strings.billType.tr,
            style: CustomStyle.darkHeading4TextStyle.copyWith(
              fontWeight: FontWeight.w600,
              color: Get.isDarkMode
                  ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                  : CustomColor.primaryTextColor,
            ),
          ),
          verticalSpace(Dimensions.heightSize * 0.5),
          CustomInputDropDown(
            itemsList: controller.billList,
            selectMethod: controller.billMethodselected,
            onChanged: ((v) {
              controller.billMethodselected.value = v!.name!;
              controller.automaticCharge.value = v.localTransactionFee!;
              controller.automaticMin.value = v.minLocalTransactionAmount!;
              controller.automaticMax.value = v.maxLocalTransactionAmount!;

              // Rate & currency get
              controller.automaticRate.value = v.receiverCurrencyRate!;
              controller.automaticSelectedCurrency.value =
                  v.receiverCurrencyCode!;
              controller.getExchangeRate(r: v.receiverCurrencyRate);

              if (v.itemType == "AUTOMATIC") {
                controller.isAutomatic.value = true;
                controller.exchangeRateUpdate();
                controller.getAutomaticFee();
              } else {
                controller.isAutomatic.value = false;
                controller.getFee(rate: controller.rate.value);
              }
            }),
          ),
          verticalSpace(Dimensions.heightSize),
          _billMonthWidget(context),
          //bill number input
          PrimaryInputWidget(
            controller: controller.billNumberController,
            hint: Strings.enterBillNumber.tr,
            label: Strings.billNumber,
          ),
          verticalSpace(Dimensions.heightSize),
          PrimaryTextInputWidget(
            controller: controller.amountController,
            hint: Strings.zero00,
            labelText: Strings.amount,
            onChanged: (v) {
              if (controller.isAutomatic.value) {
                controller.exchangeRateUpdate();
                controller.getAutomaticFee();
              } else {
                controller.getFee(rate: controller.rate.value);
              }
            },
            suffixIcon: Container(
              height: Dimensions.inputBoxHeight,
              alignment: Alignment.center,
              width: Dimensions.widthSize * 7.5,
              decoration: BoxDecoration(
                color: CustomColor.primaryLightColor,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(Dimensions.radius * 0.5),
                  bottomRight: Radius.circular(Dimensions.radius * 0.5),
                ),
              ),
              child: Obx(
                () => DropdownButton<MainUserWallet>(
                  hint: Text(
                    controller.selectMainWallet.value!.currency.code,
                    style: GoogleFonts.inter(
                      color: CustomColor.whiteColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  iconEnabledColor: CustomColor.whiteColor,
                  iconSize: Dimensions.heightSize * 1.5,
                  dropdownColor: CustomColor.primaryLightColor,
                  underline: Container(),
                  items: controller.walletsList
                      .map<DropdownMenuItem<MainUserWallet>>(
                    (value) {
                      return DropdownMenuItem<MainUserWallet>(
                        value: value,
                        child: Text(
                          value.currency.code,
                          style: GoogleFonts.inter(
                            color: CustomColor.whiteColor,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    },
                  ).toList(),
                  onChanged: (MainUserWallet? value) {
                    controller.selectMainWallet.value = value!;
                    controller.isCrypto.value = value.currency.type == "CRYPTO";
                    controller.rate.value = double.parse(value.currency.rate);
                    controller.exchangeRateUpdate();
                    controller.getFee(rate: double.parse(value.currency.rate));
                    controller.getAutomaticFee();
                  },
                ),
              ),
            ),
          ),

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
              return controller.isAutomatic.value
                  ? LimitWidget(
                      fee:
                          '${controller.automaticTotalFee.value.toStringAsFixed(controller.isCrypto.value ? cryptoPrecision : fiatPrecision)} ${controller.selectMainWallet.value!.currency.code}',
                      limit:
                          '${controller.automaticLimitMin.value.toStringAsFixed(controller.isCrypto.value ? cryptoPrecision : fiatPrecision)} - ${controller.automaticLimitMax.value.toStringAsFixed(controller.isCrypto.value ? cryptoPrecision : fiatPrecision)} ${controller.selectMainWallet.value!.currency.code}')
                  : LimitWidget(
                      fee:
                          '${controller.totalFee.value.toStringAsFixed(controller.isCrypto.value ? cryptoPrecision : fiatPrecision)} ${controller.selectMainWallet.value!.currency.code}',
                      limit:
                          '${controller.manualLimitMin.value.toStringAsFixed(controller.isCrypto.value ? cryptoPrecision : fiatPrecision)} - ${controller.manualLimitMax.value.toStringAsFixed(controller.isCrypto.value ? cryptoPrecision : fiatPrecision)} ${controller.selectMainWallet.value!.currency.code}',
                    );
            },
          ),
        ],
      ),
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: Dimensions.marginSizeVertical * 2,
      ),
      child: controller.isInsertLoading
          ? const CustomLoadingAPI()
          : PrimaryButton(
              title: Strings.payBill.tr,
              onPressed: () {
                if (controller.limitMin.value <=
                        double.parse(controller.amountController.text) &&
                    controller.limitMax.value >=
                        double.parse(controller.amountController.text)) {
                  controller.type.value =
                      controller.getType(controller.billMethodselected.value)!;
                  controller
                      .billPayApiProcess(
                          amount: controller.amountController.text,
                          billNumber: controller.billNumberController.text,
                          type: controller.type.value)
                      .then(
                        (value) => StatusScreen.show(
                          // ignore: use_build_context_synchronously
                          context: context,
                          subTitle: Strings.yourBillPaySuccess.tr,
                          onPressed: () {
                            Get.offAllNamed(Routes.bottomNavBarScreen);
                          },
                        ),
                      );
                } else {
                  CustomSnackBar.error(Strings.pleaseFollowTheLimit);
                }
              }),
    );
  }

  _billMonthWidget(BuildContext context) {
    return Column(
      crossAxisAlignment: crossStart,
      children: [
        CustomTitleHeadingWidget(
          text: Strings.billMonths.tr,
          style: CustomStyle.darkHeading4TextStyle.copyWith(
            fontWeight: FontWeight.w600,
            color: Get.isDarkMode
                ? CustomColor.primaryDarkTextColor.withOpacity(0.7)
                : CustomColor.primaryTextColor,
          ),
        ),
        verticalSpace(Dimensions.heightSize * 0.5),
        InputDropDown(
          itemsList: controller.billMonthsList,
          selectMethod: controller.selectedBillMonths,
          onChanged: ((v) => controller.selectedBillMonths.value = v!),
        ),
        verticalSpace(Dimensions.heightSize),
      ],
    );
  }
}
