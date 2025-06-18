import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:qrpay/agentlib/custom_assets/assets.gen.dart';
import 'package:qrpay/agentlib/language/english.dart';
import 'package:qrpay/agentlib/utils/dimensions.dart';
import 'package:qrpay/agentlib/utils/size.dart';
import 'package:qrpay/agentlib/views/others/custom_image_widget.dart';

import '../../../agentlib/widgets/buttons/primary_button.dart';
import '../../../agentlib/widgets/text_labels/title_subtitle_widget.dart';
// import 'package:qrpay/agentlib/buttons/primary_button.dart';
// import 'package:qrpay/agentlib/text_labels/title_subtitle_widget.dart';

class StatusScreen {
  static show({required BuildContext context,
    required String subTitle,
    required VoidCallback onPressed,
    bool ifSuccess = true}) {
    var widget = PopScope(
        canPop: false,
        onPopInvokedWithResult: (isTrue,value)
    {},
    child: Scaffold(
    backgroundColor: Colors.transparent,
    body: Center(
    child: Container(
    decoration: BoxDecoration(
    color: Theme.of(context).scaffoldBackgroundColor,
    borderRadius: BorderRadius.circular(Dimensions.radius),
    ),
    child: Padding(
    padding: EdgeInsets.symmetric(
    horizontal: Dimensions.marginSizeHorizontal),
    child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
    CustomImageWidget(
    path: ifSuccess
    ? Assets.clipart.confirmation
        : Assets.clipart.waitForApproval,
    height: Dimensions.iconSizeLarge * 6,
    width: Dimensions.iconSizeLarge * 6,
    ),
    verticalSpace(18),
    TitleSubTitleWidget(
    title: ifSuccess
    ? Strings.congratulations.tr
        : Strings.opps.tr,
    subtitle: subTitle,
    crossAxisAlignment: crossCenter,
    ),
    verticalSpace(32),
    PrimaryButton(
    title: Strings.okay.tr,
    onPressed: onPressed,
    borderColor: Theme.of(context).primaryColor,
    buttonColor: Theme.of(context).primaryColor,
    )
    ],
    ),
    ),
    ),
    ),
    ),
    );

    showDialog(
    context: context,
    builder: (context) {
    return widget;
    });
  }
}
