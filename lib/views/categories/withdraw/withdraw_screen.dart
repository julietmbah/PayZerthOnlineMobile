import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/controller/drawer/pin_controller.dart';
import 'package:qrpay/controller/profile/update_profile_controller.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/widgets/inputs/pn_nput_wdget.dart';

import '../../../backend/utils/custom_loading_api.dart';
import '../../../controller/categories/withdraw_controller/withdraw_controller.dart';
import '../../../language/english.dart';
import '../../../utils/dimensions.dart';
import '../../../utils/size.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/others/customInput_widget.dart/withdraw_keyboard_widget.dart';

class WithdrawScreen extends StatelessWidget {
  WithdrawScreen({super.key});

  final controller = Get.put(WithdrawController());
  final pController = Get.put(PinController());
  final UpdateProfileController profController = Get.put(UpdateProfileController());


  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: Strings.withdraw),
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
      physics: const BouncingScrollPhysics(),
      children: [
        WithdrawKeyboardWidget(
          isLoading: controller.isInsertLoading.obs,
          buttonText: Strings.withdraw,
          onTap: () {

            debugPrint(controller.selectedCurrencyAlias.value);
             if (controller.amountTextController.text.isNotEmpty) {
              if (controller.selectedCurrencyType.value.contains("AUTOMATIC")) {
                if (controller.selectedCurrencyAlias.value
                    .contains('flutterwave')) {
                  controller.automaticPaymentFlutterwaveInsertProcess();
                }
                else if (controller.selectedCurrencyAlias.value
                    .contains('zerth')) {
                  profController.profileModel.data?.user.pin == null ?
                  Get.dialog(_createPinSheet(context)) :
                  controller.automaticPaymentSafeHavenInsertProcess();
                }
              } else {
                controller.manualPaymentGetGatewaysProcess();
              }
            }
          },
        ),
      ],
    );
  }
  Widget _createPinSheet(BuildContext context) {
    return Material(

        child: SizedBox(
          height: 400,
          child: Padding(
            padding: EdgeInsets.only(
              left: Dimensions.marginSizeHorizontal,
              right: Dimensions.marginSizeVertical,
            ),
            child: Column(
            mainAxisSize: mainMin,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: Dimensions.widthSize * 4.5,
                      height: Dimensions.heightSize * 0.55,
                      margin: EdgeInsets.only(
                        top: Dimensions.heightSize,
                        bottom: Dimensions.heightSize * 1.5,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          Dimensions.radius,
                        ),
                        color: Colors.grey.shade400,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                  const Text(
                    'Create transaction Pin ',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700
                    ),),
                  const SizedBox(height: 16),
                  const Text(
                    'You need to create a transaction Pin to authorize your transactions, Enter your 4-digit pin to continue',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500
                    ),),
                  const SizedBox(height: 16),
                  PinInputFieldWidget(controller: pController.otpController,),
                //  const SizedBox(height: 40),

                  _buttonWidget(context, pController)
                ]

            ),
          ),
        )
    );
  }
  _buttonWidget(BuildContext context, PinController controller) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 2),
      child: Obx(
            () => controller.isLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
          onPressed: () {

            if (controller.otpController.text != '') {
              controller.createPinProcess();
            }
          },
          title: "Create Pin",
        ),
      ),
    );
  }
}
