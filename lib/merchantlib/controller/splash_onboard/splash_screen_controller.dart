import 'package:get/get.dart';

import 'package:qrpay/merchantlib/backend/local_storage/local_storage.dart';
import 'package:qrpay/merchantlib/language/language_controller.dart';
import 'package:qrpay/merchantlib/routes/routes.dart';
import 'navigator_plug.dart';

final languageController = Get.find<MerchantLanguageController>();

class SplashController extends GetxController {
  final navigatorPlug = NavigatorPlug();

  @override
  void onReady() {
    super.onReady();
    navigatorPlug.startListening(
      seconds: 3,
      onChanged: () {
        LocalStorages.isLoggedIn()
            ? Get.offAndToNamed(Routes.signInScreen)
            : Get.offAndToNamed(
                LocalStorages.isOnBoardDone()
                    ? Routes.signInScreen
                    : Routes.onboardScreen,
              );
      },
    );
  }

  @override
  void onClose() {
    navigatorPlug.stopListening();
    super.onClose();
  }
}
