// ignore_for_file: prefer_const_constructors, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';

import '../../backend/local_storage/local_storage.dart';
import '../../routes/routes.dart';

class FingerprintController extends GetxController {
  final LocalAuthentication auth = LocalAuthentication();
  SupportState supportState = SupportState.unknown;

  @override
  void onInit() async {
    await auth.isDeviceSupported().then(
          (bool isSupported) => supportState =
              isSupported ? SupportState.supported : SupportState.unsupported,
        );
    if (LocalStorages.isLoggedIn()) {
      bool isAuthenticated = await Authentication.authenticateWithBiometrics();

      if (isAuthenticated) {
        ///TODO'::::::::::::::::::Here HERE HERE!!!!!!!!!!';
        // Get.offAndToNamed(Routes.bottomNavBarScreen); // To switch to ZERTH PAY
        //  Get.offAllNamed(Routes.hpNavBarScreen); // To switch to holypay
        // Get.offAllNamed(Routes.bottomNavBarScreen); // To switch to Paycom

        // Get.offAllNamed(Routes.bottomNavBarScreen); // To Switch to PAYSTREET
        Get.offAllNamed(Routes.bottomNavBarScreen); // To Switch to Fynix
        // Get.offAllNamed(Routes.bottomNavBarScreen); // To Switch to Tsaro
      } else {
        debugPrint('isAuthenticated : false');
      }
    }
    super.onInit();
  }
}

enum SupportState {
  unknown,
  supported,
  unsupported,
}

class Authentication {
  static Future<bool> authenticateWithBiometrics() async {
    final LocalAuthentication localAuthentication = LocalAuthentication();
    bool isBiometricSupported = await localAuthentication.isDeviceSupported();
    bool canCheckBiometrics = await localAuthentication.canCheckBiometrics;

    bool isAuthenticated = false;

    try {
      if (isBiometricSupported && canCheckBiometrics) {
        isAuthenticated = await localAuthentication.authenticate(
          localizedReason: 'Please complete the biometrics to proceed.',
          options: const AuthenticationOptions(biometricOnly: true),
        );
      }
    } on PlatformException catch (e) {
      print(e);
    }

    return isAuthenticated;
  }
}
