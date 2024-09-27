import 'package:get/get.dart';

import 'package:qrpay/merchantlib/controller/auth/registration/kyc_form_controller.dart';
import 'package:qrpay/merchantlib/controller/splash_onboard/splash_screen_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SplashController());
    Get.put(BasicDataController());
  }
}
