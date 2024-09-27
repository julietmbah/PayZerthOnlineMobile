// import 'dart:async';
//
// import 'package:get/get.dart';
//
// import 'package:qrpay/agentlib/backend/local_storage/local_storage.dart';
// import 'package:qrpay/agentlib/language/language_controller.dart';
// import 'package:qrpay/agentlib/routes/routes.dart';
//
// final languageController = Get.find<LanguageController>();
//
// class SplashController extends GetxController {
//   @override
//   void onReady() async {
//     super.onReady();
//     _goToScreen();
//   }
//
//   _goToScreen() async {
//     Timer(
//       const Duration(seconds: 6),
//       () {
//         if (!languageController.isLoading) {
//           LocalStorage.isLoggedIn()
//               ? Get.offAndToNamed(Routes.signInScreen)
//               : Get.offAndToNamed(
//                   LocalStorage.isOnBoardDone()
//                       ? Routes.signInScreen
//                       : Routes.onboardScreen,
//                 );
//         }
//       },
//     );
//   }
// }
import 'package:get/get.dart';

import 'package:qrpay/agentlib/backend/local_storage/local_storage.dart';
import 'package:qrpay/agentlib/backend/services/navigator_plug.dart';
import 'package:qrpay/agentlib/routes/routes.dart';


class SplashController extends GetxController {
  final navigatorPlug = NavigatorPlug();

  @override
  void onReady() {
    super.onReady();
    navigatorPlug.startListening(
        seconds: 3,
        onChanged: () {
          LocalStorage.isLoggedIn()
              ? Get.offAndToNamed(Routes.signInScreen)
              : Get.offAndToNamed(
            LocalStorage.isOnBoardDone()
                ? Routes.signInScreen
                : Routes.onboardScreen,
          );
        }

    );
  }

  @override
  void onClose() {
    navigatorPlug.stopListening();
    super.onClose();
  }
}
