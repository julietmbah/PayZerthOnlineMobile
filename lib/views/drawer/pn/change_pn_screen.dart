import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/controller/drawer/pin_controller.dart';
import 'package:qrpay/utils/dimensions.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/utils/size.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/widgets/buttons/primary_button.dart';
import 'package:qrpay/widgets/inputs/password_input_widget.dart';
import 'package:qrpay/widgets/inputs/pn_nput_wdget.dart';

import '../../../controller/drawer/change_password_controller.dart';
import '../../../language/english.dart';

class ChangePinScreen extends StatelessWidget {
  ChangePinScreen({super.key});

  final controller = Get.put(PinController());
  final pinKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {

    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: 'Change Pin'),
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
    return Form(
      key: pinKey,
      child: Column(
        children: [
          verticalSpace(Dimensions.heightSize * 2),
          PinInputFieldWidget(
            controller: controller.oldPinController,
          ),
          verticalSpace(Dimensions.heightSize),
          PinInputFieldWidget(
            controller: controller.newPinController,

          ),
          verticalSpace(Dimensions.heightSize),
          PinInputFieldWidget(
            controller: controller.confirmPinController,

          ),
        ],
      ),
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
            // controller.gotoNavigation();
            if (pinKey.currentState!.validate()) {
              controller.changePinProcess();
            }
          },
          title: Strings.changePassword,
        ),
      ),
    );
  }
}
