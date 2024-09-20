import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../backend/model/api_key/api_key_model.dart';
import '../../backend/model/common/common_success_model.dart';
import '../../backend/services/api_services.dart';

class ApiKeyController extends GetxController {
  final primaryKeyController = TextEditingController();
  final secretKeyController = TextEditingController();

  @override
  void onInit() {
    getApiKeyData();
    super.onInit();
  }

  final _isLoading = false.obs;

  bool get isLoading => _isLoading.value;
  late ApiKeyModel _apiKeyModel;

  ApiKeyModel get apiKeyModel => _apiKeyModel;

  Future<ApiKeyModel> getApiKeyData() async {
    _isLoading.value = true;
    update();

    // calling  from api service
    await ApiServices.apiKeyApi().then((value) {
      _apiKeyModel = value!;
      primaryKeyController.text = _apiKeyModel.data.clientId;
      secretKeyController.text = _apiKeyModel.data.clientSecret;
      _isLoading.value = false;
      update();
    }).catchError((onError) {
      log.e(onError);
    });
    update();
    return _apiKeyModel;
  }

  final _isConfirmLoading = false.obs;

  bool get isConfirmLoading => _isConfirmLoading.value;

  late CommonSuccessModel _productionModeModel;

  CommonSuccessModel get productionModeModel => _productionModeModel;

  Future<CommonSuccessModel> changeProductionModeProcess() async {
    _isConfirmLoading.value = true;
    Map<String, String> inputBody = {};

    await ApiServices.productionModeApi(body: inputBody).then((value) {
      _productionModeModel = value!;
      _isConfirmLoading.value = false;
      update();
    }).catchError((onError) {
      log.e(onError);
    });
    _isConfirmLoading.value = false;
    update();
    return _productionModeModel;
  }
}
