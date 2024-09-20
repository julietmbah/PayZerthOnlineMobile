import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';

import '../../language/language_controller.dart';
import '../text_labels/title_heading5_widget.dart';

class TransactionWidget extends StatelessWidget {
  const TransactionWidget({
    super.key,
    required this.amount,
    required this.title,
    required this.dateText,
    this.status,
    required this.transaction,
    required this.monthText,
    this.requestMoney = false,
  });

  final String title, monthText, dateText, amount, transaction;
  final String? status;
  final bool requestMoney;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: Dimensions.marginSizeVertical * 0.3),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimensions.radius),
          color: Theme.of(context).primaryColor.withOpacity(0.05),
        ),
        padding: EdgeInsets.only(right: Dimensions.paddingSize * 0.2),
        child: Row(
          children: [
            Expanded(
                flex: 4,
                child: Container(
                  margin: EdgeInsets.only(
                    left: Dimensions.marginSizeVertical * 0.4,
                    top: Dimensions.marginSizeVertical * 0.5,
                    bottom: Dimensions.marginSizeVertical * 0.5,
                    right: Dimensions.marginSizeVertical * 0.4,
                  ),
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(
                    vertical: Dimensions.paddingSize * 0.1,
                    horizontal: Dimensions.marginSizeHorizontal * 0.3,
                  ),
                  decoration: BoxDecoration(
                    color: Get.isDarkMode
                        ? CustomColor.primaryDarkScaffoldBackgroundColor
                            .withOpacity(0.4)
                        : Theme.of(context)
                            .colorScheme
                            .surface
                            .withOpacity(0.5),
                    borderRadius: BorderRadius.circular(Dimensions.radius),
                  ),
                  child: Column(
                    mainAxisAlignment: mainCenter,
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: crossCenter,
                    children: [
                      TitleHeading4Widget(
                        text: dateText,
                        fontSize: Dimensions.headingTextSize3 * 1.5,
                        fontWeight: FontWeight.w800,
                        color: Get.isDarkMode
                            ? CustomColor.whiteColor
                            : Theme.of(context).primaryColor,
                      ),
                      TitleHeading4Widget(
                        text: monthText,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: Get.isDarkMode
                            ? CustomColor.whiteColor
                            : Theme.of(context).primaryColor,
                      ),
                      verticalSpace(Dimensions.heightSize * 0.5)
                    ],
                  ),
                )),
            Expanded(
              flex: 7,
              child: Column(
                crossAxisAlignment: crossStart,
                mainAxisAlignment: mainCenter,
                children: [
                  TitleHeading3Widget(
                    text: Get.find<LanguageController>().getTranslation(
                      snakeCaseToCamelCase(title) == 'transferMoney'
                          ? Strings.transferMoneyAppL
                          : snakeCaseToCamelCase(title),
                    ),
                    fontSize: Dimensions.headingTextSize4,
                  ),
                  verticalSpace(Dimensions.widthSize * 0.7),
                  CustomTitleHeadingWidget(
                    text: transaction,
                    style: CustomStyle.darkHeading4TextStyle.copyWith(
                      fontSize: Dimensions.headingTextSize5,
                      fontWeight: FontWeight.normal,
                      color: Get.isDarkMode
                          ? CustomColor.primaryDarkTextColor
                          : CustomColor.primaryLightTextColor,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 5,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Dimensions.marginSizeHorizontal * 0.4,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    TitleHeading3Widget(
                      text: amount,
                      fontSize: Dimensions.headingTextSize5,
                    ),
                    Visibility(
                      visible: !requestMoney && status != null,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: Dimensions.paddingSize * .5,
                          vertical: Dimensions.paddingSize * .1,
                        ),
                        decoration: BoxDecoration(
                          color: status == 'pending'
                              ? CustomColor.yellowColor.withOpacity(1)
                              : status == 'success'
                                  ? CustomColor.greenColor.withOpacity(1)
                                  : CustomColor.redColor.withOpacity(1),
                          borderRadius:
                              BorderRadius.circular(Dimensions.radius),
                        ),
                        child: TitleHeading5Widget(
                          text: status ?? "",
                          fontSize: Dimensions.headingTextSize5,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Visibility(
                      visible: requestMoney && status != null,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: Dimensions.paddingSize * .5,
                          vertical: Dimensions.paddingSize * .1,
                        ),
                        decoration: BoxDecoration(
                          color: status == 'pending' || status == '0'
                              ? CustomColor.yellowColor.withOpacity(0.4)
                              : status == 'success'
                                  ? CustomColor.greenColor.withOpacity(0.4)
                                  : CustomColor.redColor.withOpacity(0.4),
                          borderRadius:
                              BorderRadius.circular(Dimensions.radius),
                        ),
                        child: TitleHeading5Widget(
                          text: Get.find<LanguageController>().getTranslation(
                              snakeCaseToCamelCase(status ?? '')),
                          fontSize: Dimensions.headingTextSize5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String snakeCaseToCamelCase(String input) {
    List<String> parts = input.split('-');
    String camelCase = parts.first.toLowerCase() +
        parts
            .sublist(1)
            .map((part) =>
                part[0].toUpperCase() + part.substring(1).toLowerCase())
            .join();
    return camelCase;
  }
}
