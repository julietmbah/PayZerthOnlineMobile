// ignore_for_file: prefer_const_constructors, use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';
import 'package:http/http.dart' as http;

import '../../backend/local_storage/local_storage.dart';
import '../../backend/services/api_endpoint.dart';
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
    
    // Only attempt biometric authentication if user is logged in and has valid session
    if (LocalStorages.isLoggedIn() && LocalStorages.getToken() != null) {
      try {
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
          debugPrint('Biometric authentication failed or session expired');
          // If authentication failed due to expired token, user will be on login screen
        }
      } catch (e) {
        debugPrint('Error during biometric authentication: $e');
        // Stay on login screen if there's an error
      }
    } else {
      debugPrint('User not logged in or token missing, staying on login screen');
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
        
        // If biometric authentication succeeds, validate token
        if (isAuthenticated) {
          isAuthenticated = await _validateUserSession();
        }
      }
    } on PlatformException catch (e) {
      print(e);
    }

    return isAuthenticated;
  }
  
  static Future<bool> _validateUserSession() async {
    try {
      // Check if user is logged in and token exists
      if (!LocalStorages.isLoggedIn() || LocalStorages.getToken() == null) {
        debugPrint('User not logged in or token missing');
        return false;
      }
      
      // Make a simple API call to validate token
      final response = await http.get(
        Uri.parse(ApiEndpoint.profileURL),
        headers: {
          'Authorization': 'Bearer ${LocalStorages.getToken()}',
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        debugPrint('Token validation successful');
        return true;
      } else if (response.statusCode == 401) {
        debugPrint('Token expired, clearing session');
        await LocalStorages.logout();
        return false;
      } else {
        debugPrint('Token validation failed with status: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      debugPrint('Token validation error: $e');
      return false;
    }
  }
}
