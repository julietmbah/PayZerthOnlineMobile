import 'package:qrpay/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../backend/model/common/common_success_model.dart';
import '../../backend/services/api_services.dart';
import '../profile/update_profile_controller.dart';

class PinController extends GetxController {

  final UpdateProfileController profController = Get.put(UpdateProfileController());

  final oldPinController = TextEditingController();
  final newPinController = TextEditingController();
  final confirmPinController = TextEditingController();
  final otpController = TextEditingController();
  final emailTextController = TextEditingController();


  void gotoNavigation() {
    Get.toNamed(Routes.bottomNavBarScreen);
  }

  //!loading api
  final _isLoading = false.obs;

  bool get isLoading => _isLoading.value;

  late CommonSuccessModel _commonSuccessModel;

  CommonSuccessModel get commonSuccessModel => _commonSuccessModel;


  Future<CommonSuccessModel> changePinProcess() async {
    _isLoading.value = true;
    update();
    Map<String, dynamic> inputBody = {
      'current_pin': oldPinController.text,
      'pin': newPinController.text,
      'pin_confirmation': confirmPinController.text

    };
    // calling login api from api service
    await ApiServices.pinChangeApi(body: inputBody).then((value) {
      _commonSuccessModel = value!;
      Get.offAllNamed(Routes.bottomNavBarScreen);
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    _isLoading.value = false;
    update();
    return _commonSuccessModel;
  }

  Future<CommonSuccessModel> createPinProcess() async {
    _isLoading.value = true;
    update();
    Map<String, dynamic> inputBody = {
      'pin': newPinController.text,
      'pin_confirmation': confirmPinController.text

    };
    // calling login api from api service
    await ApiServices.pinCreateApi(body: inputBody).then((value) {
      _commonSuccessModel = value!;
      Get.offAllNamed(Routes.bottomNavBarScreen);
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    _isLoading.value = false;
    update();
    return _commonSuccessModel;
  }

  Future<CommonSuccessModel> verEmailPinProcess() async {
    _isLoading.value = true;
    update();
    Map<String, dynamic> inputBody = {
       "email":  profController.profileModel.data?.user.email,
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
      "email": emailTextController.text,
      "code": otpController.text,
    };
    // calling login api from api service
    await ApiServices.pinVerfyOtpApi(body: inputBody).then((value) {
      _commonSuccessModel = value!;
      Get.offAllNamed(Routes.resetPinScreen);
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
      "email": emailTextController.text,
      "code": otpController.text,
      'pin': newPinController.text,
    };
    // calling login api from api service
    await ApiServices.pinUpdateApi(body: inputBody).then((value) {
      _commonSuccessModel = value!;
      Get.offAllNamed(Routes.bottomNavBarScreen);
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    _isLoading.value = false;
    update();
    return _commonSuccessModel;
  }


}
