// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/backend/services/api_services.dart';
import 'package:qrpay/backend/utils/custom_snackbar.dart';
import 'package:qrpay/model/referrer_details_model.dart';
import 'package:qrpay/model/refferal_history_model.dart';

class ReferralController extends GetxController {
  final isLoading = false.obs;

  final int userId = LocalStorages.getUserId() ?? 0;

  final referrerDetails = Rx<ReferrerDetailsModel?>(null);
  final referralTrxHistory = <ReferralHistoryModel?>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Fetch all data when the controller is initialized.
    // This method is also ideal for pull-to-refresh on the main referral screen.
    fetchAllData();
  }

  /// Fetches all referral data in parallel and manages a single loading state.
  Future<void> fetchAllData() async {
    // This prevents multiple simultaneous fetches, e.g., on rapid screen entry.
    if (isLoading.value) return;

    isLoading.value = true;
    try {
      // Run both API calls in parallel for better performance.
      await Future.wait([
        fetchReferrerDetails(),
        fetchReferralTrxHistory(),
      ]);
    } catch (e) {
      // The individual methods will show specific errors.
      // Rethrowing allows UI components like RefreshIndicator to handle the error state.
    } finally {
      isLoading.value = false;
    }
  }

  // fetch referrer details
  Future<void> fetchReferrerDetails() async {
    try {
      final value = await ApiServices.getReferralDetailApi(userId);
      referrerDetails.value = value;
    } catch (e) {
      debugPrint("Error fetching referrer details: $e");
      CustomSnackBar.error('Failed to load referral details.');
      rethrow; // Rethrow to allow callers like Future.wait to fail.
    }
  }

  // fetch referral History
  Future<void> fetchReferralTrxHistory() async {
    try {
      final value = await ApiServices.getReferralTrxHistoryApi(userId);
      referralTrxHistory.value = value;
    } catch (e) {
      debugPrint("Error fetching referral history: $e");
      CustomSnackBar.error('Failed to load referral history.');
      rethrow; // Rethrow to allow callers like Future.wait to fail.
    }
  }
}
