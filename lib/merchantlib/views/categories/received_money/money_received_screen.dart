import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:qrpay/merchantlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/merchantlib/utils/custom_color.dart';
import 'package:qrpay/merchantlib/utils/custom_style.dart';
import 'package:qrpay/merchantlib/utils/responsive_layout.dart';
import 'package:qrpay/merchantlib/utils/size.dart';
import 'package:qrpay/merchantlib/utils/strings.dart';
import 'package:qrpay/merchantlib/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/merchantlib/widgets/buttons/primary_button.dart';
import 'package:qrpay/merchantlib/widgets/text_labels/custom_title_heading_widget.dart';
import 'package:share_plus/share_plus.dart';

import '../../../controller/money_receiver_controller/money_receiver_controller.dart';
import '../../../custom_assets/assets.gen.dart';
import '../../../utils/dimensions.dart';
import '../../../widgets/inputs/copy_with_input.dart';

class MoneyReceiveScreen extends StatelessWidget {
  MoneyReceiveScreen({super.key});

  final controller = Get.put(MoneyReceiverController());

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: AppBarWidget(text: Strings.moneyReceive.tr),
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
          horizontal: Dimensions.marginSizeHorizontal * 0.9),
      physics: const BouncingScrollPhysics(),
      children: [
        _imgWidget(context),
        _inputWidget(context),
        _buttonWidget(context),
      ],
    );
  }

  _imgWidget(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Dimensions.paddingSize,
        vertical: Dimensions.paddingSize * 1,
      ),
      decoration: BoxDecoration(
        color: CustomColor.whiteColor,
        borderRadius: BorderRadius.circular(Dimensions.radius * 1.5),
      ),
      alignment: Alignment.center,
      height: MediaQuery.of(context).size.height * 0.3,
      margin: EdgeInsets.symmetric(
        vertical: Dimensions.marginSizeVertical * 1.4,
        horizontal: Dimensions.marginSizeHorizontal * 1.2,
      ),
      child: SizedBox(
        width: Dimensions.widthSize * 24,
        height: Dimensions.heightSize * 22,
        child: FadeInImage(
          height: double.infinity,
          width: double.infinity,
          fit: BoxFit.cover,
          image: NetworkImage(controller.receiveMoneyModel.data.qrCode),
          placeholder: AssetImage(
            Assets.qr.qRcode.path,
          ),
          imageErrorBuilder: (context, error, stackTrace) {
            return Image.asset(
              Assets.qr.qRcode.path,
              height: double.infinity,
              width: double.infinity,
              fit: BoxFit.cover,
            );
          },
        ),
      ),
    );
  }

  _inputWidget(BuildContext context) {
    return Column(
      crossAxisAlignment: crossStart,
      children: [
        CopyInputWidget(
          suffixIcon: Assets.icon.copy,
          onTap: () {
            Clipboard.setData(
                    ClipboardData(text: controller.inputController.text))
                .then((_) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(Strings.copiedToClipBoard.tr),
                ),
              );
            });
          },
          controller: controller.inputController,
          hint: '7QRpdfhgb351gaj',
          label: Strings.qrAddress.tr,
        ),
        verticalSpace(Dimensions.heightSize * 0.3),
        CustomTitleHeadingWidget(
          text: Strings.useAppForInstant.tr,
          textAlign: TextAlign.justify,
          style: CustomStyle.darkHeading4TextStyle.copyWith(
            fontSize: Dimensions.headingTextSize5,
            fontWeight: FontWeight.w500,
            color: Get.isDarkMode
                ? CustomColor.whiteColor.withOpacity(0.5)
                : Theme.of(context).primaryColor.withOpacity(0.4),
          ),
        )
      ],
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: Dimensions.marginSizeVertical * 4,
        bottom: Dimensions.marginSizeVertical * 0.4,
      ),
      child: PrimaryButton(
          title: Strings.share.tr,
          onPressed: () {
            Share.share(controller.receiveMoneyModel.data.qrCode);
          }),
    );
  }
}
