import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/controller/drawer/pin_controller.dart';
import 'package:qrpay/language/english.dart';
import 'package:qrpay/utils/dimensions.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/utils/size.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/widgets/buttons/primary_button.dart';
import 'package:qrpay/widgets/inputs/password_input_widget.dart';

import '../../../widgets/inputs/primary_input_filed.dart';


class VerifyEmailPinScreen extends StatelessWidget {
  VerifyEmailPinScreen({super.key});

  final controller = Get.put(PinController());


  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: 'Verify Email'),
        body: _bodyWidget(context),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(
          horizontal: Dimensions.marginSizeHorizontal * 0.9),
      physics: const BouncingScrollPhysics(),
      children: [
        _inputWidget(context),
        _buttonWidget(context),
      ],
    );
  }

  _inputWidget(BuildContext context) {
    return Column(
      children: [
        verticalSpace(Dimensions.heightSize * 2),
        PrimaryInputWidget(
          controller: controller.emailTextController,
          hint: Strings.enterEmailAddress.tr,
          label: Strings.emailAddress.tr,

        ),
        verticalSpace(Dimensions.heightSize),

      ],
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 2),
      child: Obx(
            () => controller.isLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
          onPressed: () {

            if (controller.emailTextController.text != '') {
              controller.verEmailPinProcess();
            }
          },
          title: "Verify Email",
        ),
      ),
    );
  }
}
