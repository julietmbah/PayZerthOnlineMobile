import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/agentlib/backend/utils/custom_snackbar.dart';
import 'package:qrpay/routes/routes.dart';

import '../../../backend/model/categories/make_payment/check_merchant_scan_model.dart';
import '../../../backend/model/categories/make_payment/make_payment_info_model.dart';
import '../../../backend/model/common/common_success_model.dart';
import '../../../backend/model/wallets/wallets_model.dart';
import '../../../backend/services/api_services.dart';
import '../../../language/english.dart';
import '../../wallets/wallets_controller.dart';

class MakePaymentController extends GetxController {
  final copyInputController = TextEditingController();
  final remarkController = TextEditingController();
  final senderAmountController = TextEditingController();
  final receiverAmountController = TextEditingController();
  final walletsController = Get.find<WalletsController>();

  RxDouble fee = 0.0.obs;
  RxDouble limitMin = 0.0.obs;
  RxDouble limitMax = 0.0.obs;
  RxDouble min = 0.0.obs;
  RxDouble max = 0.0.obs;
  RxDouble percentCharge = 0.0.obs;
  RxDouble fixedCharge = 0.0.obs;
  RxDouble rate = 0.0.obs;
  RxDouble baseCurrRate = 0.0.obs;
  RxDouble totalFee = 0.0.obs;

  String enteredAmount = "";
  String transferFeeAmount = "";
  String totalCharge = "";
  String youWillGet = "";
  String payableAmount = "";
  RxString checkUserMessage = "".obs;
  RxBool isValidUser = false.obs;
  Rxn<MainUserWallet> selectReceiverWallet = Rxn<MainUserWallet>();
  Rxn<MainUserWallet> selectSenderWallet = Rxn<MainUserWallet>();
  RxDouble receiverExchangeRate = 0.0.obs;
  RxDouble senderExchangeRate = 0.0.obs;
  List<MainUserWallet> walletsList = [];
  void gotoPreview() {
    Get.toNamed(Routes.makePaymentPreviewScreen);
  }

  @override
  void onInit() {
    getMakePaymentInfoData();
    super.onInit();
  }

  // ---------------------------------------------------------------------------
  //                              Get Send Money Info Data
  // ---------------------------------------------------------------------------

  // -------------------------------Api Loading Indicator-----------------------
  //
  final _isLoading = false.obs;

  bool get isLoading => _isLoading.value;

  // -------------------------------Define API Model-----------------------------
  //
  late MakePaymentInfoModel _makePaymentInfoModel;

  MakePaymentInfoModel get makePaymentInfoModel => _makePaymentInfoModel;

  // ------------------------------API Function---------------------------------
  //
  Future<MakePaymentInfoModel> getMakePaymentInfoData() async {
    _isLoading.value = true;
    update();
    await ApiServices.makePaymentInfoApi().then((value) {
      _makePaymentInfoModel = value!;

      baseCurrRate.value = _makePaymentInfoModel.data.baseCurrRate;

      limitMin.value =
          _makePaymentInfoModel.data.makePaymentcharge.minLimit.toDouble();
      limitMax.value =
          _makePaymentInfoModel.data.makePaymentcharge.maxLimit.toDouble();

      min.value =
          _makePaymentInfoModel.data.makePaymentcharge.minLimit.toDouble();
      max.value =
          _makePaymentInfoModel.data.makePaymentcharge.maxLimit.toDouble();

      percentCharge.value =
          _makePaymentInfoModel.data.makePaymentcharge.percentCharge.toDouble();
      fixedCharge.value =
          _makePaymentInfoModel.data.makePaymentcharge.fixedCharge.toDouble();

      // Get wallets info
      receiverExchangeRate.value = walletsController.exchangeRate.value;
      senderExchangeRate.value = walletsController.exchangeRate.value;

      // Get payment
      selectReceiverWallet.value =
          walletsController.walletsInfoModel.data?.userWallets.first;
      selectSenderWallet.value =
          walletsController.walletsInfoModel.data?.userWallets.first;
      for (var element
          in walletsController.walletsInfoModel.data!.userWallets) {
        walletsList.add(
          MainUserWallet(
            balance: element.balance,
            currency: element.currency,
            status: element.status,
          ),
        );
      }
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    _isLoading.value = false;
    update();
    return _makePaymentInfoModel;
  }

  // ---------------------------------------------------------------------------
  //                             Check User Exist
  // ---------------------------------------------------------------------------

  // -------------------------------Api Loading Indicator-----------------------
  //
  final _isCheckUserLoading = false.obs;

  bool get isCheckUserLoading => _isCheckUserLoading.value;

  // -------------------------------Define API Model-----------------------------
  //
  late CommonSuccessModel _checkUserExistModel;

  CommonSuccessModel get checkUserExistModel => _checkUserExistModel;

  // ------------------------------API Function---------------------------------
  //
  Future<CommonSuccessModel> getMerchantUserExistDate() async {
    _isCheckUserLoading.value = true;

    Map<String, dynamic> inputBody = {'email': copyInputController.text};
    update();

    await ApiServices.checkMerchantExistApi(body: inputBody).then((value) {
      _checkUserExistModel = value!;
      checkUserMessage.value = _checkUserExistModel.message.success.first;
      isValidUser.value = true;
      update();
    }).catchError((onError) {
      checkUserMessage.value = Strings.notValidUser;
      isValidUser.value = false;
      log.e(onError);
    });

    _isCheckUserLoading.value = false;
    update();
    return _checkUserExistModel;
  }

  // ---------------------------------------------------------------------------
  //                             Check User With Qr Code
  // ---------------------------------------------------------------------------

  // -------------------------------Define API Model-----------------------------
  //
  late CheckMercantWithQrCodeModel _checkMerchantWithQrCodeModel;

  CheckMercantWithQrCodeModel get checkMerchantWithQrCodeModel =>
      _checkMerchantWithQrCodeModel;

  // ------------------------------API Function---------------------------------
  //
  Future<CheckMercantWithQrCodeModel> getCheckMerchantWithQrCodeData(
      String qrcode) async {
    _isCheckUserLoading.value = true;

    Map<String, dynamic> inputBody = {'qr_code': qrcode};
    update();

    await ApiServices.checkMerchantWithQrCodeApi(body: inputBody).then((value) {
      _checkMerchantWithQrCodeModel = value!;
      copyInputController.clear();
      copyInputController.text =
          _checkMerchantWithQrCodeModel.data.merchantMobile;
      isValidUser.value = true;
      update();
    }).catchError((onError) {
      isValidUser.value = false;
      log.e(onError);
    });

    _isCheckUserLoading.value = false;
    update();
    return _checkMerchantWithQrCodeModel;
  }

  // ---------------------------------------------------------------------------
  //                             Check User Exist
  // ---------------------------------------------------------------------------
  // -------------------------------Api Loading Indicator-----------------------
  //
  final _isSendMoneyLoading = false.obs;

  bool get isSendMoneyLoading => _isSendMoneyLoading.value;

  // -------------------------------Define API Model-----------------------------
  //
  late CommonSuccessModel _makePaymentModelData;

  CommonSuccessModel get makePaymentModelData => _makePaymentModelData;

  // ------------------------------API Function---------------------------------
  //
  // Future<CommonSuccessModel> makePaymentProcess() async {
  //   _isSendMoneyLoading.value = true;

  //   Map<String, dynamic> inputBody = {
  //     'email': copyInputController.text,
  //     'sender_amount': senderAmountController.text,
  //     'sender_wallet': selectSenderWallet.value!.currency.code,
  //     'receiver_amount': senderAmountController.text,
  //     'receiver_wallet': selectReceiverWallet.value!.currency.code,
  //     'remark': remarkController.text,
  //   };
  //   update();

  //   await ApiServices.makePaymentApi(body: inputBody).then((value) {
  //     _makePaymentModelData = value!;
  //     update();
  //   }).catchError((onError) {
  //     isValidUser.value = false;
  //     log.e(onError);
  //   });

  //   _isSendMoneyLoading.value = false;
  //   update();
  //   return _makePaymentModelData;
  // }







Future<CommonSuccessModel?> makePaymentProcess() async {
    print('🎯 makePaymentProcess - Starting payment process');

    _isSendMoneyLoading.value = true;

    // Validate input data before making API call
    print('📝 makePaymentProcess - Validating input data...');
    print('📝 Email: ${copyInputController.text}');
    print('📝 Sender Amount: ${senderAmountController.text}');
    print('📝 Sender Wallet: ${selectSenderWallet.value?.currency.code}');
    print('📝 Receiver Amount: ${senderAmountController.text}');
    print('📝 Receiver Wallet: ${selectReceiverWallet.value?.currency.code}');
    print('📝 Remark: ${remarkController.text}');

    // Null checks for required fields
    if (selectSenderWallet.value == null) {
      print('❌ makePaymentProcess - Sender wallet is null');
      CustomSnackBar.error('Please select sender wallet');
      _isSendMoneyLoading.value = false;
      update();
      return null;
    }

    if (selectReceiverWallet.value == null) {
      print('❌ makePaymentProcess - Receiver wallet is null');
      CustomSnackBar.error('Please select receiver wallet');
      _isSendMoneyLoading.value = false;
      update();
      return null;
    }

    Map<String, dynamic> inputBody = {
      'email': copyInputController.text,
      'sender_amount': senderAmountController.text,
      'sender_wallet': selectSenderWallet.value!.currency.code,
      'receiver_amount': senderAmountController.text,
      'receiver_wallet': selectReceiverWallet.value!.currency.code,
      'remark': remarkController.text,
    };

    print('📤 makePaymentProcess - Request body: $inputBody');
    update();

    try {
      print('🔄 makePaymentProcess - Calling API...');

      CommonSuccessModel? result =
          await ApiServices.makePaymentApi(body: inputBody);

      if (result != null) {
        print('✅ makePaymentProcess - API call successful');
        _makePaymentModelData = result;
        isValidUser.value = true;

        // Show success message
        if (result.message.success.isNotEmpty) {
          CustomSnackBar.success(result.message.success.first);
        }
      } else {
        print('❌ makePaymentProcess - API returned null');
        isValidUser.value = false;
      }
    } catch (onError) {
      print('❌ makePaymentProcess - Error caught: $onError');
      print('❌ makePaymentProcess - Error type: ${onError.runtimeType}');
      isValidUser.value = false;
      log.e('🐞 Controller error in makePaymentProcess ==> $onError');

      // Show specific error message based on error type
      if (onError is FormatException) {
        CustomSnackBar.error('Invalid response format from server');
      } else {
        CustomSnackBar.error('Payment process failed');
      }
    } finally {
      _isSendMoneyLoading.value = false;
      update();
    }

    print('🏁 makePaymentProcess - Process completed');
    return _makePaymentModelData;
  }
  RxDouble getFee({required double rate}) {
    double value = fixedCharge.value * rate;
    value = value +
        (double.parse(senderAmountController.text.isEmpty
                ? '0.0'
                : senderAmountController.text) *
            (percentCharge.value / 100));

    if (senderAmountController.text.isEmpty) {
      totalFee.value = 0.0;
    } else {
      totalFee.value = value;
    }

    debugPrint(totalFee.value.toStringAsPrecision(2));
    return totalFee;
  }

  updateExchangeRate() {
    receiverExchangeRate.value = selectReceiverWallet.value!.currency.rate /
        selectSenderWallet.value!.currency.rate;
    senderExchangeRate.value = selectSenderWallet.value!.currency.rate /
        selectReceiverWallet.value!.currency.rate;

    getFee(rate: selectSenderWallet.value!.currency.rate);
  }

  void getSenderAmount() {
    double receiverAmount =
        double.tryParse(receiverAmountController.text) ?? 0.0;
    senderAmountController.text =
        (receiverAmount * senderExchangeRate.value).toStringAsFixed(2);
    getFee(rate: selectSenderWallet.value!.currency.rate);
  }

  void getReceiverAmount() {
    double senderAmount = double.tryParse(senderAmountController.text) ?? 0.0;
    receiverAmountController.text =
        (senderAmount * receiverExchangeRate.value).toStringAsFixed(2);
    getFee(rate: selectSenderWallet.value!.currency.rate);
  }

  updateLimit() {
    limitMin.value = min.value * selectSenderWallet.value!.currency.rate;
    limitMax.value = max.value * selectSenderWallet.value!.currency.rate;
  }
}
