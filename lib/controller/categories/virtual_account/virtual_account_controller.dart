

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/backend/model/categories/virtual_card/virtual_account/virtual_account_model.dart';
import 'package:qrpay/backend/services/safehaven/safehaven_servce.dart';

class VirtualAccountController extends GetxController{

  var vc = {};
  final isLoading = false.obs;
 VirtualAccountModel? virtualAccountModel;



  Future<VirtualAccountModel?>  getVirtualAccountData() async {
    isLoading.value = true;
    update();
    try {
      final value = await SafehavenServices.virtualAccountApi();

      if (value != null) {
        virtualAccountModel = value;
        isLoading.value = false;
        update();
        return virtualAccountModel;
      }
    } catch (onError) {
      log.e(onError);
    }
    isLoading.value = false;
    update();
    return null;
  }


  Future<VirtualAccountModel?>  createVirtualAccount( String type) async {
    isLoading.value = true;
    update();
    Map<String, dynamic> payload ={
      "account_currency" : "NGN",
      "account_type" : type,
    };
    try {
      final value = await SafehavenServices.createVirtualAccountApi(
        payload
      );

      if (value != null) {
        isLoading.value = false;
        update();
        getVirtualAccountData();

        update();
        return virtualAccountModel;

      }
    } catch (onError) {
      log.e(onError);
      update();

    }
    isLoading.value = false;
    update();
    return null;
  }

}