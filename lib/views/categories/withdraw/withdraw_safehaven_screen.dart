import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/utils/dimensions.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/utils/size.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/widgets/buttons/primary_button.dart';
import 'package:qrpay/widgets/dropdown/safehaven_banks_drop_down.dart';

import '../../../controller/categories/withdraw_controller/withdraw_controller.dart';
import '../../../language/english.dart';
import '../../../widgets/dropdown/flutter_wave_banks_branches.dart';
import '../../../widgets/dropdown/flutter_wave_banks_drop_down.dart';
import '../../../widgets/inputs/primary_input_filed.dart';
import '../../../widgets/others/congratulation_widget.dart';

class WithdrawSafeHavenScreen extends StatelessWidget {
  WithdrawSafeHavenScreen({super.key});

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
       // bottomNavigationBar: _buttonWidget(context),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSize * 0.9),
        child: Column(

          children: [
            _inputWidget(context),
            verticalSpace(Dimensions.heightSize * 5),
            _buttonWidget(context),
          ],
        ),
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
            const SafeHavenBanksDropDown(),
            PrimaryInputWidget(
              controller: controller.accountNumberController,
              hint: Strings.enterAccountNumber.tr,
              label: Strings.accountNumber.tr,
              onFieldSubmitted: (value) {
                controller.isButtonEnable.value = false;
                controller.validateAccountProcess().then((value) {
                  controller.beneficiaryNameController.text =
                  controller.validatedBankUserModel.data!.accountName!;
                  controller.sessionId.value =
                  controller.validatedBankUserModel.data!.sessionId!;
                }
                );
              },
            ),
            verticalSpace(Dimensions.heightSize * .8),
            controller.isInsertLoading ? const CustomLoadingAPI() : SizedBox(),
            verticalSpace(Dimensions.heightSize * .8),
            PrimaryInputWidget(
              controller: controller.beneficiaryNameController ,
              hint: '',
              label: Strings.beneficiaryName.tr,
              readOnly: true,
              onFieldSubmitted: (value) {
                controller.isButtonEnable.value = false;
              },
            ),
            verticalSpace(Dimensions.heightSize * .8),
            PrimaryInputWidget(
              controller: controller.amountPayableController,
              hint: Strings.enterAmount.tr,
              label: Strings.amount.tr,
              readOnly: true,
              onFieldSubmitted: (value) {
                controller.isButtonEnable.value = false;
              },
            ),
            verticalSpace(Dimensions.heightSize * .8),
            PrimaryInputWidget(
              controller: controller.remarTextController,
              hint: Strings.enterRemark.tr,
              label: Strings.remark.tr,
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
                controller.safeHavenWithdrawalProcess().then(
                      (value) {
                    if (context.mounted) {
                      StatusScreen.show(
                        context: context,
                        subTitle: controller.safehavenSuccessModel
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
