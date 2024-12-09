// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';
// import 'package:qrpay/agentlib/routes/routes.dart';
// import 'package:qrpay/agentlib/utils/dimensions.dart';
// import 'package:qrpay/agentlib/utils/responsive_layout.dart';
// import 'package:qrpay/agentlib/utils/size.dart';
// import 'package:qrpay/agentlib/widgets/appbar/appbar_widget.dart';
// import 'package:qrpay/agentlib/widgets/buttons/primary_button.dart';
//
// import 'package:qrpay/agentlib/controller/categories/withdraw_controller/withdraw_controller.dart';
// import 'package:qrpay/agentlib/language/english.dart';
// import 'package:qrpay/agentlib/widgets/dropdown/flutter_wave_banks_drop_down.dart';
// import 'package:qrpay/agentlib/widgets/inputs/primary_input_filed.dart';
// import 'package:qrpay/agentlib/widgets/others/congratulation_widget.dart';
//
// class WithdrawFlutterWaveScreen extends StatelessWidget {
//   WithdrawFlutterWaveScreen({super.key});
//
//   final controller = Get.put(WithdrawController());
//   final formKey = GlobalKey<FormState>();
//
//   @override
//   Widget build(BuildContext context) {
//     return ResponsiveLayout(
//       mobileScaffold: Scaffold(
//         appBar: const AppBarWidget(text: Strings.withdraw),
//         body: Obx(
//           () => controller.isLoading
//               ? const CustomLoadingAPI()
//               : _bodyWidget(context),
//         ),
//         bottomNavigationBar: _buttonWidget(context),
//       ),
//     );
//   }
//
//   _bodyWidget(BuildContext context) {
//     return SingleChildScrollView(
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSize * 0.9),
//         child: Column(
//           children: [
//             _inputWidget(context),
//           ],
//         ),
//       ),
//     );
//   }
//
//   _inputWidget(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 1),
//       child: Form(
//         key: formKey,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             PrimaryInputWidget(
//               controller: controller.accountNumberController,
//               hint: Strings.enterAccountNumber.tr,
//               label: Strings.accountNumber.tr,
//               onFieldSubmitted: (value) {
//                 controller.isButtonEnable.value = false;
//               },
//             ),
//             verticalSpace(Dimensions.heightSize * .8),
//             PrimaryInputWidget(
//               controller: controller.beneficiaryNameController,
//               hint: Strings.enterBeneficiaryName.tr,
//               label: Strings.beneficiaryName.tr,
//               onFieldSubmitted: (value) {
//                 controller.isButtonEnable.value = false;
//               },
//             ),
//             verticalSpace(Dimensions.heightSize * .8),
//             const FlutterWaveBanksDropDown(),
//           ],
//         ),
//       ),
//     );
//   }
//
//   _buttonWidget(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.all(Dimensions.paddingSize * .5),
//       child: Obx(
//         () => controller.isConfirmManualLoading
//             ? const CustomLoadingAPI()
//             : PrimaryButton(
//                 title: Strings.confirm,
//                 onPressed: () {
//                   if (formKey.currentState!.validate()) {
//                     controller.flutterwavePaymentProcess().then((value) =>
//                         StatusScreen.show(
//                             // ignore: use_build_context_synchronously
//                             context: context,
//                             subTitle: controller.manualPaymentConfirmModel
//                                 .message.success.first,
//                             onPressed: () {
//                               controller.isButtonEnable.value = false;
//                               Get.offAllNamed(Routes.bottomNavBarScreen);
//                             }));
//                   }
//                 }),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/agentlib/backend/utils/custom_loading_api.dart';
import 'package:qrpay/agentlib/routes/routes.dart';
import 'package:qrpay/agentlib/utils/dimensions.dart';
import 'package:qrpay/agentlib/utils/responsive_layout.dart';
import 'package:qrpay/agentlib/utils/size.dart';
import 'package:qrpay/agentlib/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/agentlib/widgets/buttons/primary_button.dart';

import 'package:qrpay/agentlib/controller/categories/withdraw_controller/withdraw_controller.dart';
import 'package:qrpay/agentlib/language/english.dart';
import 'package:qrpay/agentlib/widgets/dropdown/flutter_wave_banks_drop_down.dart';
import 'package:qrpay/agentlib/widgets/dropdown/flutter_wave_branch_dropdown.dart';
import 'package:qrpay/agentlib/widgets/inputs/primary_input_filed.dart';
import 'package:qrpay/agentlib/widgets/others/congratulation_widget.dart';

class WithdrawFlutterWaveScreen extends StatelessWidget {
  WithdrawFlutterWaveScreen({super.key});

  final controller = Get.put(WithdrawController());
  final formKey = GlobalKey<FormState>();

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
        bottomNavigationBar: _buttonWidget(context),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSize * 0.9),
      child: Column(
        children: [
          _inputWidget(context),
        ],
      ),
    );
  }

  _inputWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical * 1),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FlutterWaveBanksDropDown(),
            if (controller.isBranch.value)
              const FlutterWaveBanksBranchesDropDown(),
            PrimaryInputWidget(
              controller: controller.accountNumberController,
              keyboardType: TextInputType.number,
              hint: Strings.enterAccountNumber.tr,
              label: Strings.accountNumber.tr,
              onFieldSubmitted: (value) {
                controller.isButtonEnable.value = false;
                controller.checkAccountInfo();
              },
            ),
            verticalSpace(Dimensions.heightSize * .8),
            PrimaryInputWidget(
              controller: controller.beneficiaryNameController,
              hint: Strings.enterBeneficiaryName.tr,
              label: Strings.beneficiaryName,
              onFieldSubmitted: (value) {
                controller.isButtonEnable.value = false;
              },
            ),
          ],
        ),
      ),
    );
  }

  _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(Dimensions.paddingSize * .5),
      child: Obx(
        () => controller.isConfirmManualLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
                title: Strings.confirm,
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    controller.flutterwavePaymentProcess().then(
                      (value) {
                        if (context.mounted) {
                          StatusScreen.show(
                            context: context,
                            subTitle: controller.manualPaymentConfirmModel
                                .message.success.first,
                            onPressed: () {
                              controller.isButtonEnable.value = false;
                              Get.offAllNamed(Routes.bottomNavBarScreen);
                            },
                          );
                        }
                      },
                    );
                  }
                }),
      ),
    );
  }
}
