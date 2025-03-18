import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/Tsaro/components/c_elevated_button.dart';
import 'package:qrpay/Tsaro/components/c_text_form_field.dart';
import 'package:qrpay/Tsaro/components/secondary_button.dart';
import 'package:qrpay/Tsaro/constants.dart';
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/backend/utils/custom_loading_api.dart';
import 'package:qrpay/controller/auth/login/signin_controller.dart';
import 'package:qrpay/controller/fingerprint/fingerprint_controller.dart';
import 'package:qrpay/language/language_controller.dart';
import 'package:qrpay/widgets/others/custom_glass/custom_glass_widget.dart';

import '../../../merchantlib/utils/strings.dart';
import '../../../routes/routes.dart';
import '../../../utils/dimensions.dart';
import '../../../utils/size.dart';
import '../../../widgets/buttons/primary_button.dart';
import '../../../widgets/inputs/primary_input_filed.dart';
import '../../../widgets/text_labels/title_heading2_widget.dart';
import '../../../widgets/text_labels/title_heading4_widget.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});


  final controller = Get.put(SignInController());

  final phoneNumberFormKey = GlobalKey<FormState>();

  final signInFormKey = GlobalKey<FormState>();

  final forgotPasswordFormKey = GlobalKey<FormState>();

  final fingerprintController = Get.put(FingerprintController());
  final languageController = Get.put(LanguageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColor,
      body: RPadding(
        padding: REdgeInsets.symmetric(
          horizontal: 24.w,
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: 200.h,
                ),
                Text(
                  'Holla, Welcome Back!',
                  style: largeTextStyle,
                ),
                SizedBox(
                  height: 8.h,
                ),
                Text(
                  'Login or create an account and experience amazing mobile payment and financial settlements',
                  style: xSmallTextStyle,
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: 60.h,
                ),
                CTextFormField(
                  hintText: 'E-mail',
                  textControllor: controller.emailController,
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.text,
                ),
                SizedBox(
                  height: 20.h,
                ),
                CTextFormField(
                  textControllor: controller.passwordController,
                  textInputAction: TextInputAction.done,
                  keyboardType: TextInputType.text,
                  hintText: 'Password',
                  /*suffixIcon: IconButton(
                    onPressed: () {
                      pp.toggleIsObscure();
                    },
                    icon: Icon(
                      pp.isObscure
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: primaryColor,
                    ),
                  ),*/
                  // validator: (value) {
                  //   if (value == null || value.isEmpty) {
                  //     return 'Please enter password';
                  //   } else if (value.length < 7) {
                  //     return 'Please enter at least 8 characters password';
                  //   }
                  //   return null;
                  // },
                ),
                SizedBox(
                  height: 12.h,
                ),
                InkWell(
                  onTap: () => _openDialogue(context),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      'Forgot Password',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF767D88),
                      ),
                      // textAlign: TextAlign.left,
                    ),
                  ),
                ),
                SizedBox(
                  height: 24.h,
                ),
                SizedBox(
                  width: double.infinity,
                  child: CElevatedButton(
                    child: const Text('Sign In'),
                    onPressed: () {
                      controller.loginProcess();
                    },
                  ),
                ),
                SizedBox(
                  height: 16.h,
                ),
                Visibility(
                  visible:
                  fingerprintController.supportState == SupportState.supported &&
                      LocalStorages.isLoggedIn(),
                  child: PrimaryButton(
                    title: Strings.signInWithTouchId.tr,
                    onPressed: () async {
                      bool isAuthenticated =
                      await Authentication.authenticateWithBiometrics();

                      if (isAuthenticated) {
                        ///TODO'::::::::::::::::::Here HERE HERE!!!!!!!!!!';
                        Get.offAndToNamed(
                            Routes.tsaroNavBarScreen); // To switch to TSARO
                        // Get.offAllNamed(Routes.hpNavBarScreen); // To switch to holypay
                        //   Get.offAllNamed(Routes.pcNavBarScreen); // To switch to Paycom
                      } else {
                        debugPrint('isAuthenticated : false');
                      }
                    },
                    buttonTextColor: whiteColor,
                  ),
                ),
                SizedBox(
                  height: 24.h,
                ),
                InkWell(
                  onTap: () {
                    controller.onPressedSignUP();
                  },
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Text.rich(
                      textAlign: TextAlign.left,
                      TextSpan(
                        children: [
                          TextSpan(
                              text: 'Not Register? ', style: xSmallTextStyle),
                          TextSpan(
                              text: 'Create an Account',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF160D07),
                              )),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  _openDialogue(
      BuildContext context,
      ) {
    return showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.transparent,
        alignment: Alignment.center,
        insetPadding: EdgeInsets.all(Dimensions.paddingSize * 0.3),
        contentPadding: EdgeInsets.zero,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Builder(
          builder: (context) {
            var width = MediaQuery.of(context).size.width;
            return Stack(
              children: [
                Container(
                  width: width * 0.84,
                  margin: EdgeInsets.all(Dimensions.paddingSize * 0.5),
                  padding: EdgeInsets.all(Dimensions.paddingSize * 0.9),
                  decoration: BoxDecoration(
                    color: Get.isDarkMode
                        ? primarySurfaceColor
                        : whiteColor,
                    borderRadius:
                    BorderRadius.circular(Dimensions.radius * 1.4),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: crossStart,
                    children: [
                      SizedBox(height: Dimensions.heightSize * 2),
                      TitleHeading2Widget(text: Strings.forgotPassword.tr),
                      verticalSpace(Dimensions.heightSize * 0.5),
                      TitleHeading4Widget(
                          text: Strings.pleaseEnterYourRegister.tr),
                      SizedBox(height: Dimensions.heightSize * 1),
                      Form(
                        key: forgotPasswordFormKey,
                        child: PrimaryInputWidget(
                          controller: controller.emailForgotController,
                          hint: Strings.enterEmailAddress.tr,
                          label: Strings.emailAddress.tr,
                        ),
                      ),
                      verticalSpace(Dimensions.heightSize * 0.5),
                      Obx(
                            () => controller.isLoading2
                            ? const CustomLoadingAPI()
                            : PrimaryButton(
                          title: Strings.forgotPassword.tr,
                          onPressed: () {
                            if (forgotPasswordFormKey.currentState!
                                .validate()) {
                              controller.goToForgotEmailVerification();
                            }
                          },
                          borderColor: primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: const CircleAvatar(
                        backgroundColor: primaryColor,
                        child: Icon(
                          Icons.close,
                          color: whiteColor,
                        ),
                      )),
                ),
              ],
            );
          },
        ),
      ).customGlassWidget(
        blurY: 1,
        blurX: 1,
      ),
    );
  }
}


