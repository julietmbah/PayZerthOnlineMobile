

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/backend/model/categories/virtual_card/virtual_account/virtual_account_model.dart';
import 'package:qrpay/backend/services/safehaven/safehaven_servce.dart';

class VirtualAccountController extends GetxController{

  var vc = {};
  final _isLoading = false.obs;
 VirtualAccountModel? virtualAccountModel;



  Future<VirtualAccountModel?>  getVirtualAccountData() async {
    _isLoading.value = true;
    update();
    try {
      final value = await SafehavenServices.virtualAccountApi();

      if (value != null) {
        virtualAccountModel = value;
        _isLoading.value = false;
        update();
        return virtualAccountModel;
      }
    } catch (onError) {
      log.e(onError);
    }
  }

    }