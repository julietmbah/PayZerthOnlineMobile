import 'dart:core';

import 'package:qrpay/backend/model/pn/pn_model.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../backend/model/common/common_success_model.dart';
import '../../backend/services/api_services.dart';
import '../profile/update_profile_controller.dart';

class PinController extends GetxController {
  final UpdateProfileController profController =
      Get.put(UpdateProfileController());

  final emailTextController = TextEditingController();
  String? oldPin;
  String? newPin;
  String? confirmPin;
  String? otp;

  void setOldPin(String v) {
    oldPin = v;
    update();
  }

  void setNewPin(String v) {
    newPin = v;
    update();
  }

  void setConfirmPin(String v) {
    confirmPin = v;
    update();
  }

  void setOtp(String v) {
    otp = v;
    update();
  }

  void gotoNavigation() {
    Get.toNamed(Routes.bottomNavBarScreen);
  }

  //!loading api
  final _isLoading = false.obs;

  bool get isLoading => _isLoading.value;

  late CommonSuccessModel _commonSuccessModel;

  CommonSuccessModel get commonSuccessModel => _commonSuccessModel;
  PinModel pnSuccess = PinModel();

  Future<PinModel> changePinProcess() async {
    _isLoading.value = true;
    update();
    Map<String, dynamic> inputBody = {
      'current_pin': oldPin,
      'pin': newPin,
      'pin_confirmation': confirmPin
    };
    // calling login api from api service
    await ApiServices.pinChangeApi(body: inputBody).then((value) {
      pnSuccess = value!;
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    _isLoading.value = false;
    update();
    return pnSuccess;
  }

  Future<PinModel> createPinProcess() async {
    _isLoading.value = true;
    update();
    Map<String, dynamic> inputBody = {
      'pin': newPin,
      'pin_confirmation': confirmPin
    };
    // calling login api from api service
    await ApiServices.pinCreateApi(body: inputBody).then((value) {
      pnSuccess = value!;

      update();
    }).catchError((onError) {
      log.e(onError);
    });

    _isLoading.value = false;
    update();
    return pnSuccess;
  }

  Future<CommonSuccessModel> verEmailPinProcess() async {
    _isLoading.value = true;
    update();
    Map<String, dynamic> inputBody = {
      "email": profController.profileModel.data?.user.email,
    };
    // calling login api from api service
    await ApiServices.pinVerfyEmalApi(body: inputBody).then((value) {
      _commonSuccessModel = value!;
      Get.toNamed(Routes.verOtpPinScreen);
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    _isLoading.value = false;
    update();
    return _commonSuccessModel;
  }

  Future<CommonSuccessModel> verOtpPinProcess() async {
    _isLoading.value = true;
    update();
    Map<String, dynamic> inputBody = {
      "email": profController.profileModel.data?.user.email,
      "code": otp,
    };
    // calling login api from api service
    await ApiServices.pinVerfyOtpApi(body: inputBody).then((value) {
      _commonSuccessModel = value!;
      Get.toNamed(Routes.resetPinScreen);
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    _isLoading.value = false;
    update();
    return _commonSuccessModel;
  }

  Future<CommonSuccessModel> updatePinProcess() async {
    _isLoading.value = true;
    update();
    Map<String, dynamic> inputBody = {
      "email": profController.profileModel.data?.user.email,
      "code": otp,
      'pin': newPin,
      "pin_confirmation": confirmPin
    };
    // calling login api from api service
    await ApiServices.pinUpdateApi(body: inputBody).then((value) {
      _commonSuccessModel = value!;

      update();
    }).catchError((onError) {
      log.e(onError);
    });

    _isLoading.value = false;
    update();
    return _commonSuccessModel;
  }
}
