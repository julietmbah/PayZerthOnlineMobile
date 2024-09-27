import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/agentlib/utils/dimensions.dart';
import 'package:qrpay/agentlib/utils/responsive_layout.dart';
import 'package:qrpay/agentlib/utils/size.dart';
import 'package:qrpay/agentlib/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/agentlib/widgets/buttons/primary_button.dart';
import 'package:qrpay/agentlib/widgets/others/limit_widget.dart';

import 'package:qrpay/agentlib/backend/local_storage/local_storage.dart';
import 'package:qrpay/agentlib/controller/categories/remittance/remitance_controller.dart';
import 'package:qrpay/agentlib/language/english.dart';
import 'package:qrpay/agentlib/routes/routes.dart';
import 'package:qrpay/agentlib/utils/custom_color.dart';
import 'package:qrpay/agentlib/utils/custom_style.dart';
import 'package:qrpay/agentlib/widgets/inputs/country_dropdown.dart';
import 'package:qrpay/agentlib/widgets/inputs/input_with_text.dart';
import 'package:qrpay/agentlib/widgets/inputs/receiving_method_drop_down.dart';
import 'package:qrpay/agentlib/widgets/inputs/recipient_drop_down.dart';
import 'package:qrpay/agentlib/widgets/text_labels/custom_title_heading_widget.dart';

class RemittanceScreen extends StatelessWidget {
  RemittanceScreen({super.key});

  final controller = Get.put(RemittanceController());
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: Strings.remittance),
        body: Obx(
          () => controller.isLoading
              ? const CustomLoadingAPI()
              : _bodyWidget(context),
        ),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.marginSizeHorizontal * 0.9,
        ),
        children: [
          _countryInput(context),
          _dropdownInput(context),
          _selectedInputWidget(context),
          _buttonWidget(context),
        ],
      ),
    );
  }

  _countryInput(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical),
      child: Column(
        crossAxisAlignment: crossStart,
        children: [
          CustomTitleHeadingWidget(
            text: Strings.fromCountry,
            style: CustomStyle.darkHeading4TextStyle.copyWith(
              fontWeight: FontWeight.w600,
              color: Get.isDarkMode
                  ? CustomColor.primaryDarkTextColor
                  : CustomColor.primaryTextColor,
            ),
          ),
          verticalSpace(Dimensions.heightSize * 0.8),
          CountryDropDown(
            selectMethod: controller.selectedSendingCountryCurrency,
            itemsList: controller.sendingCountryCurrencyList,
            onChanged: (value) {
              controller.selectedSendingCountryCurrency.value =
                  "${value!.name} (${value.code})";
              controller.sendingCountryId.value = value.id;
              controller.selectedSendingCountryCode.value = value.code;
              controller.fromCountriesRate.value = value.rate;
              controller.isCrypto.value = value.type == "CRYPTO";
              debugPrint("=======> ${value.type}");
              controller.recipientGet;
              controller.remittanceGetRecipientProcess();
              controller.remittanceSenderRecipientProcess();
            },
          ),
          verticalSpace(Dimensions.heightSize * 0.5),
          CustomTitleHeadingWidget(
            text: Strings.toCountry,
            style: CustomStyle.darkHeading4TextStyle.copyWith(
              fontWeight: FontWeight.w600,
              color: Get.isDarkMode
                  ? CustomColor.primaryDarkTextColor
                  : CustomColor.primaryTextColor,
            ),
          ),
          verticalSpace(Dimensions.heightSize * 0.8),
          CountryDropDown(
            selectMethod: controller.selectedReceivingCountryCurrency,
            itemsList: controller.receivingCountryCurrencyList,
            onChanged: (value) {
              controller.selectedReceivingCountryCurrency.value =
                  "${value!.name} (${value.code})";
              controller.receivingCountryId.value = value.id;
              controller.selectedReceivingCountryCode.value = value.code;
              controller.toCountriesRate.value = value.rate;
              controller.recipientGet;
              controller.remittanceGetRecipientProcess();
              controller.remittanceSenderRecipientProcess();
            },
          ),
        ],
      ),
    );
  }

  _dropdownInput(BuildContext context) {
    return Column(
      crossAxisAlignment: crossStart,
      children: [
        verticalSpace(Dimensions.heightSize * 0.5),
        //!receiving method
        CustomTitleHeadingWidget(
          text: Strings.transactionType,
          style: CustomStyle.labelTextStyle.copyWith(
            color: Get.isDarkMode
                ? CustomColor.primaryDarkTextColor
                : CustomColor.primaryTextColor,
          ),
        ),
        verticalSpace(Dimensions.heightSize * 0.5),
        ReceivingMethodDropDown(
          onChanged: (value) {
            controller.selectedMethod.value = value!.labelName;
            controller.selectedTrxType.value = value.fieldName;
            controller.remittanceGetRecipientProcess();
            controller.remittanceSenderRecipientProcess();
          },
          itemsList: controller.transactionTypeList,
          selectMethod: controller.selectedMethod,
        ),
        verticalSpace(Dimensions.heightSize * 0.8),

        CustomTitleHeadingWidget(
          text: Strings.senderRecipient,
          style: CustomStyle.labelTextStyle.copyWith(
            color: Get.isDarkMode
                ? CustomColor.primaryDarkTextColor
                : CustomColor.primaryTextColor,
          ),
        ),
        verticalSpace(Dimensions.heightSize * 0.5),

        ///  get sender recipient
        Row(
          children: [
            Expanded(
              flex: 9,
              child: RecipientDropDown(
                onChanged: (value) {
                  controller.selectedSenderRecipient.value =
                      "${value!.firstname} ${value.lastname}";
                  controller.selectedSenderRecipientId.value = value.id;
                  // controller.getBankMethodInfo(value.alias);
                },
                itemsList: controller.senderRecipientList,
                selectMethod: controller.selectedSenderRecipient,
              ),
            ),
            horizontalSpace(Dimensions.widthSize * 0.5),
            Expanded(
              flex: 3,
              child: GestureDetector(
                onTap: (() {
                  Get.toNamed(Routes.addMySenderRecipientScreen);
                }),
                child: Container(
                  height: Dimensions.heightSize * 3.2,
                  width: Dimensions.widthSize * 8.2,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(Dimensions.radius * 0.5),
                    color: Theme.of(context).primaryColor,
                  ),
                  child: CustomTitleHeadingWidget(
                    text: Strings.addPlus,
                    style: CustomStyle.lightHeading4TextStyle.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: Dimensions.headingTextSize3,
                      color: CustomColor.whiteColor,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        verticalSpace(Dimensions.heightSize * 0.5),
        CustomTitleHeadingWidget(
            text: Strings.receiverRecipient,
            style: CustomStyle.labelTextStyle.copyWith(
              color: Get.isDarkMode
                  ? CustomColor.primaryDarkTextColor
                  : CustomColor.primaryTextColor,
            )),
        verticalSpace(Dimensions.heightSize * 0.5),

        /// Receiver
        Row(
          children: [
            Expanded(
              flex: 9,
              child: RecipientDropDown(
                onChanged: (value) {
                  controller.selectedRecipient.value =
                      "${value!.firstname} ${value.lastname}";
                  controller.selectedRecipientId.value = value.id;
                },
                itemsList: controller.recipientList,
                selectMethod: controller.selectedRecipient,
              ),
            ),
            horizontalSpace(Dimensions.widthSize * 0.5),
            Expanded(
              flex: 3,
              child: GestureDetector(
                onTap: (() {
                  Get.toNamed(Routes.addRecipientScreen);
                }),
                child: Container(
                  height: Dimensions.heightSize * 3.2,
                  width: Dimensions.widthSize * 8.2,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(Dimensions.radius * 0.5),
                    color: Theme.of(context).primaryColor,
                  ),
                  child: CustomTitleHeadingWidget(
                    text: Strings.addPlus,
                    style: CustomStyle.lightHeading4TextStyle.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: Dimensions.headingTextSize3,
                      color: CustomColor.whiteColor,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        verticalSpace(Dimensions.heightSize * 0.9),
      ],
    );
  }

  _selectedInputWidget(BuildContext context) {
    var currency = controller.baseCurrency.value;
    int precision = !controller.isCrypto.value
        ? LocalStorage.getFiatPrecision()
        : LocalStorage.getCryptoPrecision();
    return Column(
      crossAxisAlignment: crossStart,
      children: [
        InputWithText(
          hint: Strings.zero00,
          suffixText: controller.selectedSendingCountryCode.value.toString(),
          controller: controller.amountController,
          label: Strings.sendingAmount,
          onChanged: (amount) {
            controller.recipientGet;
            controller.getFee(rate: controller.fromCountriesRate.value);
          },
        ),
        verticalSpace(Dimensions.heightSize * 0.3),
        if (controller.selectedTrxType.value == 'bank-transfer') ...[
          LimitWidget(
              fee:
                  "${controller.totalFee.value.toStringAsFixed(precision)} $currency",
              limit:
                  "${controller.minLimit.value.toStringAsFixed(precision)} $currency - ${controller.maxLimit.value.toStringAsFixed(precision)} $currency "),
        ] else ...[
          LimitWidget(
            fee:
                "${controller.totalFee.value.toStringAsFixed(precision)} $currency",
            limit:
                "${controller.minLimit.value.toStringAsFixed(precision)} $currency - ${controller.maxLimit.value.toStringAsFixed(precision)} $currency ",
          ),
        ],
        verticalSpace(Dimensions.heightSize * 0.5),
        InputWithText(
          hint: Strings.zero00,
          suffixText: controller.selectedReceivingCountryCode.value.toString(),
          controller: controller.recipientGetController,
          label: Strings.recipientAmount,
          onChanged: (amount) {
            controller.senderSendAmount;
          },
        ),
      ],
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: Dimensions.marginSizeVertical),
      child: PrimaryButton(
          title: Strings.send,
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              controller.togoRemittancePreview();
            }
          }),
    );
  }
}
