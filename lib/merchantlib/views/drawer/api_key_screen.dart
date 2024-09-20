import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:qrpay/merchantlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/merchantlib/utils/dimensions.dart';
import 'package:qrpay/merchantlib/utils/responsive_layout.dart';

import '../../controller/drawer/api_key_controller.dart';
import '../../custom_assets/assets.gen.dart';
import '../../utils/custom_color.dart';
import '../../utils/size.dart';
import '../../utils/strings.dart';
import '../../widgets/appbar/appbar_widget.dart';
import '../../widgets/buttons/primary_button.dart';
import '../../widgets/inputs/copy_with_input.dart';
import '../../widgets/text_labels/title_heading2_widget.dart';
import '../../widgets/text_labels/title_heading4_widget.dart';
import '../../widgets/text_labels/title_heading5_widget.dart';

class APIKeyScreen extends StatelessWidget {
  APIKeyScreen({super.key});

  final controller = Get.put(ApiKeyController());

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: AppBarWidget(
          text: Strings.apiKey.tr,
        ),
        body: Obx(
          () => controller.isLoading
              ? const CustomLoadingAPI()
              : _bodyWidget(context),
        ),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _keyWidget(context),
          _buttonWidget(context),
        ],
      ),
    );
  }

  _keyWidget(BuildContext context) {
    final data = controller.apiKeyModel.data;
    return Column(
      children: [
        verticalSpace(Dimensions.heightSize * 2),
        Container(
          margin: EdgeInsets.symmetric(
            horizontal: Dimensions.marginSizeHorizontal * 0.7,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: TitleHeading2Widget(
                  text: Strings.developerAPI,
                ),
              ),
              Expanded(
                child: Row(
                  children: [
                    TitleHeading4Widget(
                      text: Strings.sandBox.tr,
                    ),
                    TitleHeading5Widget(
                      text:
                          ' (${data.mode == 'SANDBOX' ? Strings.modeOn.tr : Strings.modeOff.tr})',
                      color: Theme.of(context).primaryColor,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.symmetric(
            horizontal: Dimensions.marginSizeHorizontal * 0.7,
            vertical: Dimensions.marginSizeVertical * 0.7,
          ),
          decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.09),
              borderRadius: BorderRadius.circular(Dimensions.radius * 02)),
          child: Padding(
            padding: EdgeInsets.all(Dimensions.paddingSize * 0.5),
            child: Column(
              crossAxisAlignment: crossStart,
              children: [
                CopyInputWidget(
                  suffixIcon: Assets.icon.copy,
                  readOnly: true,
                  onTap: () {
                    Clipboard.setData(ClipboardData(
                            text: controller.primaryKeyController.text))
                        .then((_) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text(Strings.copiedToClipBoard.tr)));
                    });
                  },
                  controller: controller.secretKeyController,
                  hint: '9DnRgZjiYyVV6OEORBp',
                  label: Strings.primaryKey,
                ),
                verticalSpace(Dimensions.heightSize * 0.3),
                CopyInputWidget(
                  suffixIcon: Assets.icon.copy,
                  readOnly: true,
                  onTap: () {
                    Clipboard.setData(ClipboardData(
                            text: controller.primaryKeyController.text))
                        .then((_) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text(Strings.copiedToClipBoard.tr)));
                    });
                  },
                  controller: controller.secretKeyController,
                  hint: '9DnRgZjiYyVV6OEORBp',
                  label: Strings.secretKey.tr,
                ),
                verticalSpace(Dimensions.heightSize * 0.3),
              ],
            ),
          ),
        ),
      ],
    );
  }

  _buttonWidget(BuildContext context) {
    final data = controller.apiKeyModel.data;
    return Container(
      margin: EdgeInsets.only(
        top: Dimensions.marginSizeVertical * 4,
        bottom: Dimensions.marginSizeVertical * 0.4,
        left: Dimensions.marginSizeHorizontal * 0.6,
        right: Dimensions.marginSizeHorizontal * 0.6,
      ),
      child: PrimaryButton(
          title: data.mode == 'SANDBOX'
              ? Strings.productionLive.tr
              : Strings.productionSandBox,
          onPressed: () {
            _productionModeConfirmationWidget(context);
          }),
    );
  }

  _productionModeConfirmationWidget(
    BuildContext context,
  ) {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            backgroundColor: Colors.transparent,
            alignment: Alignment.center,
            insetPadding: EdgeInsets.all(Dimensions.paddingSize * 0.3),
            contentPadding: EdgeInsets.zero,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            content: Builder(
              builder: (context) {
                var width = MediaQuery.of(context).size.width;
                return Container(
                  width: width * 0.84,
                  margin: EdgeInsets.all(Dimensions.paddingSize * 0.5),
                  padding: EdgeInsets.all(Dimensions.paddingSize * 0.9),
                  decoration: BoxDecoration(
                    color: CustomColor.whiteColor,
                    borderRadius:
                        BorderRadius.circular(Dimensions.radius * 1.4),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: crossCenter,
                    children: [
                      SizedBox(height: Dimensions.heightSize * 1.5),
                      TitleHeading2Widget(text: Strings.confirm.tr),
                      verticalSpace(Dimensions.heightSize * 1),
                      TitleHeading4Widget(text: Strings.productionModeInfo.tr),
                      verticalSpace(Dimensions.heightSize * 2),
                      Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width * .25,
                              child: PrimaryButton(
                                title: Strings.cancel.tr,
                                onPressed: () {
                                  Get.back();
                                },
                                borderColor: CustomColor.blackColor,
                                buttonColor: CustomColor.blackColor,
                              ),
                            ),
                          ),
                          horizontalSpace(Dimensions.widthSize),
                          Expanded(
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width * .25,
                              child: Obx(
                                () => controller.isConfirmLoading
                                    ? const CustomLoadingAPI()
                                    : PrimaryButton(
                                        title: Strings.submit.tr,
                                        onPressed: () {
                                          controller
                                              .changeProductionModeProcess()
                                              .then((value) {
                                            Navigator.of(context).pop();

                                            controller.getApiKeyData();
                                          });
                                        },
                                        borderColor:
                                            Theme.of(context).primaryColor,
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        });
  }
}
