import 'dart:io';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/agentlib/controller/categories/deposit/deposti_controller.dart';
import 'package:qrpay/agentlib/utils/size.dart';
import 'package:qrpay/agentlib/widgets/text_labels/custom_title_heading_widget.dart';
import 'package:qrpay/agentlib/widgets/text_labels/title_heading4_widget.dart';

import '../../../backend/model/add_money/add_money_payment_gateway_model.dart';
import '../../../backend/services/api_endpoint.dart';
import '../../../language/english.dart';
import '../../../utils/custom_color.dart';
import '../../../utils/custom_style.dart';
import '../../../utils/dimensions.dart';
import '../../buttons/primary_button.dart';
import '../limit_with_exchange_rate_widget.dart';

class CustomAmountWidget extends StatelessWidget {
  CustomAmountWidget({
    Key? key,
    required this.buttonText,
    required this.onTap,
    required this.isLoading,
  }) : super(key: key);
  final String buttonText;
  final VoidCallback onTap;
  final controller = Get.put(DepositController());
  final RxBool isLoading;

  @override
  Widget build(BuildContext context) {
    return _bodyWidget(context);
  }

  _bodyWidget(BuildContext context) {
    return ListView(
      children: [
        _inputFieldWidget(context),
        _minMaxWidget(),
        _walletDropDownWidget(context),
        _customNumKeyBoardWidget(context),
        _buttonWidget(context)
      ],
    );
  }

  _inputFieldWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        right: Dimensions.marginSizeHorizontal * 0.5,
        top: Dimensions.marginSizeVertical,
      ),
      alignment: Alignment.topCenter,
      height: Dimensions.inputBoxHeight,
      width: double.infinity,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Directionality(
            textDirection: TextDirection.rtl,
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.60,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(width: Dimensions.widthSize * 0.7),
                  Expanded(
                    child: TextFormField(
                      style: Get.isDarkMode
                          ? CustomStyle.darkHeading2TextStyle.copyWith(
                              fontSize: Dimensions.headingTextSize3 * 2,
                            )
                          : CustomStyle.darkHeading2TextStyle.copyWith(
                              color: Theme.of(context).primaryColor,
                              fontSize: Dimensions.headingTextSize3 * 2,
                            ),
                      readOnly: true,
                      controller: controller.amountTextController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: <TextInputFormatter>[
                        FilteringTextInputFormatter.allow(
                            RegExp(r'(^-?\d*\.?\d*)')),
                        LengthLimitingTextInputFormatter(
                            6), //max length of 12 characters
                      ],
                      validator: (String? value) {
                        if (value!.isEmpty) {
                          return null;
                        } else {
                          return Strings.pleaseFillOutTheField;
                        }
                      },
                      decoration: const InputDecoration(
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        focusedErrorBorder: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  SizedBox(width: Dimensions.widthSize * 0.5),
                ],
              ),
            ),
          ),
          SizedBox(width: Dimensions.widthSize * 0.7),
          _currencyDropDownWidget(context),
        ],
      ),
    );
  }

  _customNumKeyBoardWidget(BuildContext context) {
    return GridView.count(
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      crossAxisSpacing: 10.0,
      mainAxisSpacing: 10.0,
      childAspectRatio: 3 / 1.7,
      shrinkWrap: true,
      children: List.generate(
        controller.keyboardItemList.length,
        (index) {
          return controller.inputItem(index);
        },
      ),
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        left: Dimensions.marginSizeHorizontal * 0.8,
        right: Dimensions.marginSizeHorizontal * 0.8,
        top: Platform.isAndroid ? Dimensions.marginSizeVertical * 1.8 : 0.0,
      ),
      child: Row(
        children: [
          Expanded(
            child: isLoading.value
                ? const CustomLoadingAPI()
                : PrimaryButton(
                    title: buttonText,
                    onPressed: onTap,
                    borderColor: Theme.of(context).primaryColor,
                    buttonColor: Theme.of(context).primaryColor,
                  ),
          ),
        ],
      ),
    );
  }

  _walletDropDownWidget(BuildContext context) {
    bool isTablet() {
      return MediaQuery.of(context).size.shortestSide >= 600;
    }

    return Obx(() {
      return Container(
        height: isTablet()
            ? Dimensions.buttonHeight * 0.9
            : Dimensions.buttonHeight * 0.6,
        alignment: Alignment.center,
        margin: EdgeInsets.symmetric(
          horizontal: Dimensions.marginSizeHorizontal * 2.5,
          vertical: Dimensions.marginSizeVertical * 1.5,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: Dimensions.marginSizeHorizontal * 0.8,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimensions.radius * 3),
          color: Theme.of(context).primaryColor,
        ),
        child: DropdownButton2(
          isExpanded: true,
          underline: Container(),
          iconStyleData: const IconStyleData(
            iconEnabledColor: Colors.white,
            iconDisabledColor: Colors.white,
          ),
          hint: FittedBox(
            child: Row(
              mainAxisAlignment: mainCenter,
              children: [
                Padding(
                  padding: EdgeInsets.all(Dimensions.paddingSize * 0.2),
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    backgroundImage:
                        NetworkImage(controller.selectedCurrencyImg.value),
                  ),
                ),
                horizontalSpace(Dimensions.widthSize),
                TitleHeading4Widget(
                  text: controller.selectedCurrencyName.value,
                  fontSize: isTablet()
                      ? Dimensions.headingTextSize3
                      : Dimensions.headingTextSize2 * 0.9,
                  color: CustomColor.whiteColor,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          ),
          dropdownStyleData: DropdownStyleData(maxHeight: 250.h),
          items:
              controller.currencyList.map<DropdownMenuItem<Currency>>((value) {
            return DropdownMenuItem<Currency>(
              onTap: () {
                controller.selectedCurrencyAlias.value = value.alias;
                controller.selectedCurrencyType.value = value.type;
                controller.selectedCurrencyId.value = value.id;
                controller.currencyWalletCode.value = value.currencyCode;
                controller.rate.value = value.rate;

                controller.fee.value = value.fixedCharge.toDouble();
                controller.limitMin.value =
                    value.minLimit.toDouble() / controller.rate.value;
                controller.limitMax.value =
                    value.maxLimit.toDouble() / controller.rate.value;
                controller.percentCharge.value = value.percentCharge.toDouble();
              },
              value: value,
              child: Container(
                alignment: Alignment.centerLeft,
                height: 40.h,
                child: Row(
                  children: [
                    SizedBox(
                      width: Dimensions.widthSize * 0.2,
                    ),
                    Text(
                      value.name,
                      style: TextStyle(
                        color:
                            controller.selectedCurrencyName.value == value.name
                                ? Theme.of(context).primaryColor
                                : Theme.of(context).primaryColor,
                        fontSize: Dimensions.headingTextSize4,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
          onChanged: (Currency? value) {
            controller.selectedCurrencyName.value = value!.name;

            if (value.image != '') {
              controller.selectedCurrencyImg.value =
                  "${ApiEndpoint.mainDomain}/${controller.addMoneyPaymentGatewayModel.data.imagePath}/${value.image}";
            } else {
              controller.selectedCurrencyImg.value =
                  "${ApiEndpoint.mainDomain}/${controller.addMoneyPaymentGatewayModel.data.defaultImage}";
            }
          },
        ),
      );
    });
  }

  _currencyDropDownWidget(BuildContext context) {
    bool isTablet() {
      return MediaQuery.of(context).size.shortestSide >= 600;
    }

    return Obx(() {
      return Container(
        width: MediaQuery.of(context).size.width * 0.22,
        height: isTablet()
            ? Dimensions.buttonHeight
            : Dimensions.buttonHeight * 0.65,
        alignment: Alignment.center,
        margin: EdgeInsets.symmetric(
          horizontal: Dimensions.marginSizeHorizontal * 0.1,
          vertical: Dimensions.marginSizeVertical * 0.2,
        ),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Dimensions.radius * 3),
            color: Theme.of(context).primaryColor),
        child: DropdownButton(
          underline: Container(),
          hint: TitleHeading4Widget(
            text: controller.baseCurrency.value,
            fontSize: isTablet()
                ? Dimensions.headingTextSize3
                : Dimensions.headingTextSize2,
            color: CustomColor.whiteColor,
            fontWeight: FontWeight.w500,
          ),
          icon: Icon(
            Icons.arrow_drop_down_rounded,
            color: CustomColor.whiteColor,
            size: isTablet()
                ? Dimensions.iconSizeLarge * 1.4
                : Dimensions.iconSizeLarge,
          ),
          items: controller.baseCurrencyList
              .map<DropdownMenuItem<String>>((value) {
            return DropdownMenuItem<String>(
              value: value.toString(),
              child: Container(
                alignment: Alignment.centerLeft,
                height: 40.h,
                child: CustomTitleHeadingWidget(
                  text: value.toString(),
                  style: GoogleFonts.inter(
                    color: controller.baseCurrency.value == value
                        ? Theme.of(context).primaryColor
                        : Theme.of(context).primaryColor,
                    fontSize: Dimensions.headingTextSize3,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );
          }).toList(),
          onChanged: (String? value) {
            controller.baseCurrency.value = value!;
          },
        ),
      );
    });
  }

  _minMaxWidget() {
    return Obx(
      () => Center(
        child: LimitWithExchangeRateWidget(
          exchangeRate:
              "1 ${controller.baseCurrency.value} = ${controller.rate.value.toStringAsFixed(2)} ${controller.currencyWalletCode.value}",
          fee:
              "${controller.fee.value} + ${controller.percentCharge.value}% ${controller.currencyWalletCode.value}",
          limit:
              "${controller.limitMin.value.toStringAsFixed(2)} ~ ${controller.limitMax.value.toStringAsFixed(2)} ${controller.currencyCode.value}",
        ),
      ),
    );
  }
}
