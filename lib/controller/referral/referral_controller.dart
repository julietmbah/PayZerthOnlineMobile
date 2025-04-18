import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/backend/services/api_services.dart';
import 'package:qrpay/model/referrer_details_model.dart';
import 'package:qrpay/model/refferal_history_model.dart';
import '../../../backend/model/auth/login/reset_password.dart';
import '../../../routes/routes.dart';






class ReferralController extends GetxController {


  final isLoading = false.obs;

  final int userId = LocalStorages.getUserId() ?? 0;

  final reffererDetails = Rx<ReferrerDetailsModel?>(null);
  final refferralTrxHistory = <ReferralHistoryModel?>[].obs;


  // fetch referrer details
  Future<void> fetchReferrerDetails() async {
    try {
      isLoading(true);
      await ApiServices.getReferralDetailApi(userId).then((value) {
        reffererDetails.value = value;
        log.i(value);
      });
    }
    finally {
      isLoading(false);
      debugPrint("done 1");
    }
  }

  // fetch referral History
  Future<void> fetchReferralTrxHistory() async {
    try {
      await ApiServices.getReferralTrxHistoryApi(userId).then((value) {
      refferralTrxHistory.value = value;
      log.i(value);
    });
    }
    finally {
      debugPrint("done 2");
    }
  }

  Future<void> callMethod() async {
    final (referrerDetails, refferralTrxHistory) = await (
      fetchReferrerDetails(),
      fetchReferralTrxHistory(),
    ).wait;

  }




  @override
  void onInit() {
    // TODO: implement onInit
    //callMethod();
    fetchReferrerDetails();
    super.onInit();
  }

  @override
  void dispose() {
    super.dispose();
  }
}
