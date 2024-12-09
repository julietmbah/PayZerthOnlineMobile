import 'package:google_fonts/google_fonts.dart';
import 'package:qrpay/agentlib/utils/custom_switch_loading_api.dart';
import 'package:qrpay/agentlib/utils/responsive_layout.dart';
import 'package:qrpay/agentlib/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/agentlib/widgets/others/limit_widget.dart';

import 'package:qrpay/agentlib/backend/local_storage/local_storage.dart';
import 'package:qrpay/agentlib/backend/model/wallet/wallets_model.dart';
import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/agentlib/backend/utils/custom_snackbar.dart';
import 'package:qrpay/agentlib/controller/categories/mobile_topup/mobile_topup_controller.dart';
import 'package:qrpay/agentlib/routes/routes.dart';
import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';
import 'package:qrpay/agentlib/widgets/dropdown/input_dropdown.dart';
import 'package:qrpay/agentlib/widgets/inputs/input_with_text.dart';
import 'package:qrpay/agentlib/widgets/inputs/primary_text_input_widget.dart';
import 'package:qrpay/agentlib/widgets/inputs/top_up_phone_number_with_contry_code_input.dart';
import 'package:qrpay/agentlib/widgets/others/congratulation_widget.dart';

class MobileTopUpScreen extends StatelessWidget {
  final controller = Get.put(MobileTopupController());

  MobileTopUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: Strings.mobileTopUp),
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
      padding: EdgeInsets.symmetric(
        horizontal: Dimensions.marginSizeHorizontal,
      ),
      physics: const BouncingScrollPhysics(),
      children: [
        _selectedTopUpType(context),
        if (controller.selectTopUpType.value == "AUTOMATIC") ...[
          _automaticInputWidget(context),
        ] else if (controller.selectTopUpType.value == "MANUAL") ...[
          _inputWidget(context),
        ],
        if (controller.selectTopUpType.value == "MANUAL" ||
            controller.selectTopUpType.value == "AUTOMATIC") ...[
          _buttonWidget(context),
        ]
      ],
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: Dimensions.marginSizeVertical * 2,
      ),
      child: Obx(
        () => controller.isInsertLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
                title: Strings.topUpNow,
                disable: controller.selectTopUpType.value == "AUTOMATIC" &&
                    controller.isGettingOperator.value == false,
                onPressed: () {
                  if (controller.limitMin.value <=
                          double.parse(controller.amountController.text) &&
                      controller.limitMax.value >=
                          double.parse(controller.amountController.text)) {
                    if (controller.selectTopUpType.value == "AUTOMATIC" &&
                        controller.isGettingOperator.value == true) {
                      controller.mobileTopUpAutomaticProcess().then(
                            (value) => StatusScreen.show(
                              // ignore: use_build_context_synchronously
                              context: context,
                              subTitle: Strings.yourTopUpSuccess.tr,
                              onPressed: () {
                                Get.offAllNamed(Routes.bottomNavBarScreen);
                              },
                            ),
                          );
                    } else if (controller.selectTopUpType.value == "MANUAL") {
                      controller.type.value = controller
                          .getType(controller.billMethodselected.value)!;
                      controller
                          .topUpApiProcess(
                              amount: controller.amountController.text,
                              number: controller.mobileNumberController.text,
                              type: controller.type.value)
                          .then(
                            (value) => StatusScreen.show(
                              // ignore: use_build_context_synchronously
                              context: context,
                              subTitle: Strings.yourTopUpSuccess.tr,
                              onPressed: () {
                                Get.offAllNamed(Routes.bottomNavBarScreen);
                              },
                            ),
                          );
                    }
                  } else {
                    CustomSnackBar.error(Strings.pleaseFollowTheLimit);
                  }
                },
              ),
      ),
    );
  }

  _inputWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 0.5),
      child: Column(
        crossAxisAlignment: crossStart,
        children: [
          CustomTitleHeadingWidget(
            text: Strings.mobileTopUp,
            style: CustomStyle.darkHeading4TextStyle.copyWith(
              fontWeight: FontWeight.w600,
              color: Get.isDarkMode
                  ? CustomColor.primaryDarkTextColor
                  : CustomColor.primaryTextColor,
            ),
          ),
          verticalSpace(Dimensions.heightSize * 0.5),
          InputDropDown(
            itemsList: controller.billList,
            selectMethod: controller.billMethodselected,
            onChanged: ((p0) => controller.billMethodselected.value = p0!),
          ),
          verticalSpace(Dimensions.heightSize),
          TopUpPhoneNumberInputWidget(
            isoCode: controller.isoCode,
            countryCode: controller.countryCode,
            controller: controller.mobileNumberController,
            hint: Strings.xxx,
            label: Strings.phoneNumber,
            keyBoardType: TextInputType.number,
          ),
          verticalSpace(Dimensions.heightSize),
          PrimaryTextInputWidget(
            controller: controller.amountController,
            hint: Strings.zero00,
            labelText: Strings.amount,
            onChanged: (v) {
              controller.getFee(
                rate: double.parse(
                    controller.selectMainWallet.value!.currency.rate),
              );
            },
            suffixIcon: _walletsWidget(context),
          ),
          Obx(
            () {
              int precision =
                  controller.selectMainWallet.value!.currency.type == 'FIAT'
                      ? LocalStorage.getFiatPrecision()
                      : LocalStorage.getCryptoPrecision();
              return LimitWidget(
                fee:
                    '${controller.totalFee.value.toStringAsFixed(precision)} ${controller.selectMainWallet.value!.currency.code}',
                limit:
                    '${controller.limitMin.toStringAsFixed(precision)} - ${controller.limitMax.toStringAsFixed(precision)} ${controller.selectMainWallet.value!.currency.code}',
              );
            },
          ),
        ],
      ),
    );
  }

  _selectedTopUpType(BuildContext context) {
    return Column(
      crossAxisAlignment: crossStart,
      children: [
        CustomTitleHeadingWidget(
          text: Strings.selectTopUpType,
          style: CustomStyle.darkHeading4TextStyle.copyWith(
            fontWeight: FontWeight.w600,
            color: Get.isDarkMode
                ? CustomColor.primaryDarkTextColor
                : CustomColor.primaryTextColor,
          ),
        ),
        verticalSpace(Dimensions.heightSize * 0.5),
        InputDropDown(
          itemsList: controller.topUpTypeList,
          selectMethod: controller.selectTopUpType,
          onChanged: ((p0) => controller.selectTopUpType.value = p0!),
        ),
      ],
    );
  }

  _automaticInputWidget(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: crossStart,
        children: [
          verticalSpace(Dimensions.heightSize * 0.5),
          TopUpPhoneNumberInputWidget(
            isoCode: controller.isoCode,
            countryCode: controller.countryCode,
            controller: controller.mobileNumberController,
            hint: Strings.xxx,
            label: Strings.phoneNumber,
            keyBoardType: TextInputType.number,
            onTapOutside: (v) {
              controller.getDetectOperator();
            },
            onFieldSubmitted: (v) {
              controller.getDetectOperator();
            },
          ),
          if (controller.isDetectLoading) ...[
            Padding(
              padding: EdgeInsets.only(
                top: Dimensions.paddingVerticalSize * 0.35,
              ),
              child: const CustomSwitchLoading(
                color: CustomColor.primaryDarkColor,
              ),
            )
          ],
          if (controller.isGettingOperator.value) ...[
            verticalSpace(Dimensions.heightSize * 0.5),
            if (controller.detectOperatorModel.data.data!.denominationType !=
                'FIXED')
              Column(
                children: [
                  InputWithText(
                    controller: controller.amountController,
                    hint: Strings.zero00,
                    label: Strings.amount,
                    suffixText: controller.operatorCurrency.value,
                    onChanged: (v) {
                      controller.getFee(rate: controller.rate.value);
                    },
                  ),
                  verticalSpace(Dimensions.heightSize),
                ],
              ),
            const TitleHeading4Widget(
              text: Strings.amount,
              fontWeight: FontWeight.w600,
            ),
            verticalSpace(Dimensions.heightSize * 0.7),
            if (controller.detectOperatorModel.data.data!.denominationType ==
                'FIXED') ...[
              Wrap(
                children: List.generate(
                  controller
                      .detectOperatorModel.data.data!.localFixedAmounts!.length,
                  (index) {
                    var amount = double.parse(controller.detectOperatorModel
                        .data.data!.localFixedAmounts![index]
                        .toString());
                    return InkWell(
                      highlightColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      splashColor: Colors.transparent,
                      onTap: () {
                        controller.selectedAmount.value = index;
                        controller.amountController.text = amount.toString();
                        controller.getFee(rate: controller.rate.value);
                      },
                      child: Container(
                        width: MediaQuery.sizeOf(context).width * 0.18,
                        padding: EdgeInsets.all(Dimensions.paddingSize * 0.4),
                        margin: EdgeInsets.only(
                          right: Dimensions.marginSizeHorizontal * 0.4,
                          bottom: Dimensions.marginSizeVertical * 0.4,
                        ),
                        decoration: BoxDecoration(
                          color: controller.selectedAmount.value == index
                              ? CustomColor.primaryLightColor
                              : CustomColor.kDarkBlue,
                          borderRadius:
                              BorderRadius.circular(Dimensions.radius),
                        ),
                        child: Center(
                          child: TitleHeading4Widget(
                            text: amount.toString(),
                            color: controller.selectedAmount.value != index
                                ? CustomColor.primaryLightColor
                                : Colors.white,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
            Obx(
              () {
                int precision =
                    controller.selectMainWallet.value!.currency.type == 'FIAT'
                        ? LocalStorage.getFiatPrecision()
                        : LocalStorage.getCryptoPrecision();
                var data = controller.detectOperatorModel.data.data!;
                bool isNotLocalLimit = controller.detectOperatorModel.data.data!
                            .supportsLocalAmounts ==
                        true &&
                    data.destinationCurrencyCode == data.senderCurrencyCode &&
                    data.localMinAmount == 0.0 &&
                    data.localMaxAmount == 0.0;

                return LimitWidget(
                    fee:
                        '${controller.totalFee.value.toStringAsFixed(precision)} ${controller.operatorCurrency.value}',
                    limit: isNotLocalLimit
                        ? '${controller.operatorLimitMin} - ${controller.operatorLimitMax} ${controller.operatorCurrency.value}'
                        : '${controller.operatorLocalLimitMin} - ${controller.operatorLocalLimitMax} ${controller.operatorCurrency.value}');
              },
            ),
          ]
        ],
      ),
    );
  }

  _walletsWidget(BuildContext context) {
    return Container(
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
          items: controller.walletsList.map<DropdownMenuItem<MainUserWallet>>(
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
            controller.selectMainWallet.value = value;
            if (controller.selectTopUpType.value == "AUTOMATIC") {
              controller.exchangeRate.value =
                  controller.operatorRate.value / value!.currency.rate;
              controller.getAutomaticFee(rate: value.currency.rate);
              controller.operatorLimitMin.value =
                  controller.detectOperatorModel.data.data!.minAmount! /
                      controller.exchangeRate.value;
              controller.operatorLimitMax.value =
                  (controller.detectOperatorModel.data.data!.maxAmount! /
                      controller.exchangeRate.value);
            } else {
              controller.getFee(rate: double.parse(value!.currency.rate));
              controller.limitMin.value =
                  controller.topUpInfoData.data.topupCharge.minLimit *
                      double.parse(value.currency.rate);
              controller.limitMax.value =
                  controller.topUpInfoData.data.topupCharge.maxLimit *
                      double.parse(value.currency.rate);
            }
          },
        ),
      ),
    );
  }
}
