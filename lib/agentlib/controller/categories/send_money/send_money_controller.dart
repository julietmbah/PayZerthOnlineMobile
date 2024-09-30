import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/agentlib/backend/model/categories/send_money/send_money_info_model.dart';
import 'package:qrpay/agentlib/controller/app_settings/app_settings_controller.dart';
import 'package:qrpay/agentlib/controller/wallet/wallets_controller.dart';
import 'package:qrpay/agentlib/routes/routes.dart';

import 'package:qrpay/agentlib/backend/model/categories/send_money/check_user_with_qr_code.dart';
import 'package:qrpay/agentlib/backend/model/common/common_success_model.dart';
import 'package:qrpay/agentlib/backend/model/wallet/wallets_model.dart';
import 'package:qrpay/agentlib/backend/services/api_services.dart';
import 'package:qrpay/agentlib/language/english.dart';

class SendMoneyController extends GetxController {
  final copyInputController = TextEditingController();
  final senderAmountController = TextEditingController();
  final receiverAmountController = TextEditingController();
  final walletsController = Get.put(WalletsController());
  final remarkController = TextEditingController();

  RxDouble fee = 0.0.obs;
  RxDouble limitMin = 0.0.obs;
  RxDouble limitMax = 0.0.obs;
  RxDouble percentCharge = 0.0.obs;
  RxDouble fixedCharge = 0.0.obs;
  RxDouble receiverExchangeRate = 0.0.obs;
  RxDouble senderExchangeRate = 0.0.obs;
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
  List<MainUserWallet> walletsList = [];
  int cryptoPrecision = Get.find<AgentAppSettingsController>()
      .appSettingsModel
      .data
      .appSettings
      .agent
      .basicSettings
      .cryptoPrecisionValue;
  int fiatPrecision = Get.find<AgentAppSettingsController>()
      .appSettingsModel
      .data
      .appSettings
      .agent
      .basicSettings
      .fiatPrecisionValue;

  void gotoPreview() {
    Get.toNamed(Routes.sendMoneyPreviewScreen);
  }

  @override
  void onInit() {
    getSendMoneyInfoData();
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
  late SendMoneyInfoModel _sendMoneyInfoModel;

  SendMoneyInfoModel get sendMoneyInfoModel => _sendMoneyInfoModel;

  // ------------------------------API Function---------------------------------
  //
  Future<SendMoneyInfoModel> getSendMoneyInfoData() async {
    _isLoading.value = true;
    update();

    await ApiServices.sendMoneyInfoApi().then((value) {
      _sendMoneyInfoModel = value!;
      selectReceiverWallet.value =
          walletsController.walletsInfoModel.data.userWallets.first;
      selectSenderWallet.value =
          walletsController.walletsInfoModel.data.userWallets.first;

      limitMin.value = _sendMoneyInfoModel.data.sendMoneyCharge.minLimit;
      limitMax.value = _sendMoneyInfoModel.data.sendMoneyCharge.maxLimit;
      percentCharge.value =
          _sendMoneyInfoModel.data.sendMoneyCharge.percentCharge;
      fixedCharge.value = _sendMoneyInfoModel.data.sendMoneyCharge.fixedCharge;
      receiverExchangeRate.value = walletsController.exchangeRate.value;
      senderExchangeRate.value = walletsController.exchangeRate.value;

      for (var element in walletsController.walletsInfoModel.data.userWallets) {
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
    return _sendMoneyInfoModel;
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
  Future<CommonSuccessModel> getCheckUserExistDate() async {
    _isCheckUserLoading.value = true;

    Map<String, dynamic> inputBody = {'email': copyInputController.text};
    update();

    await ApiServices.checkUserExistApi(body: inputBody).then((value) {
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
  late CheckUserWithQrCodeModel _checkUserWithQrCodeModel;

  CheckUserWithQrCodeModel get checkUserWithQrCodeModel =>
      _checkUserWithQrCodeModel;

  // ------------------------------API Function---------------------------------
  //
  Future<CheckUserWithQrCodeModel> getCheckUserWithQrCodeData(
      String qrcode) async {
    _isCheckUserLoading.value = true;

    Map<String, dynamic> inputBody = {'qr_code': qrcode};
    update();

    await ApiServices.checkUserWithQrCodeApi(body: inputBody).then((value) {
      _checkUserWithQrCodeModel = value!;
      copyInputController.clear();
      copyInputController.text = _checkUserWithQrCodeModel.data.userMobile;
      isValidUser.value = true;
      update();
    }).catchError((onError) {
      isValidUser.value = false;
      log.e(onError);
    });

    _isCheckUserLoading.value = false;
    update();
    return _checkUserWithQrCodeModel;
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
  late CommonSuccessModel _sendMoneyModel;

  CommonSuccessModel get sendMoneyModel => _sendMoneyModel;

  // ------------------------------API Function---------------------------------
  //
  Future<CommonSuccessModel> sendMoneyProcess(context) async {
    _isSendMoneyLoading.value = true;

    Map<String, dynamic> inputBody = {
      'email': copyInputController.text,
      'sender_amount': senderAmountController.text,
      'receiver_amount': receiverAmountController.text,
      'sender_wallet': selectSenderWallet.value!.currency.code,
      'receiver_wallet': selectReceiverWallet.value!.currency.code,
      'remark': remarkController.text,
    };
    update();

    await ApiServices.sendMoneyApi(body: inputBody).then((value) {
      _sendMoneyModel = value!;
      update();
      // Get.offAllNamed(Routes.bottomNavBarScreen);
    }).catchError((onError) {
      isValidUser.value = false;
      log.e(onError);
    });

    _isSendMoneyLoading.value = false;
    update();
    return _sendMoneyModel;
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
    receiverExchangeRate.value =
        double.parse(selectReceiverWallet.value!.currency.rate) /
            double.parse(selectSenderWallet.value!.currency.rate);
    senderExchangeRate.value =
        double.parse(selectSenderWallet.value!.currency.rate) /
            double.parse(selectReceiverWallet.value!.currency.rate);
    updateLimit();

    getFee(rate: double.parse(selectSenderWallet.value!.currency.rate));
  }

  void getSenderAmount() {
    int precision = selectReceiverWallet.value!.currency.type == 'FIAT' ? 2 : 8;
    double receiverAmount =
        double.tryParse(receiverAmountController.text) ?? 0.0;
    senderAmountController.text =
        (receiverAmount * senderExchangeRate.value).toStringAsFixed(precision);
    getFee(rate: double.parse(selectSenderWallet.value!.currency.rate));
  }

  void getReceiverAmount() {
    int precision = selectSenderWallet.value!.currency.type == 'FIAT' ? 2 : 8;
    double senderAmount = double.tryParse(senderAmountController.text) ?? 0.0;
    receiverAmountController.text =
        (senderAmount * receiverExchangeRate.value).toStringAsFixed(precision);
    getFee(rate: double.parse(selectSenderWallet.value!.currency.rate));
  }

  void updateLimit() {
    var limit = _sendMoneyInfoModel.data.sendMoneyCharge;
    limitMin.value =
        limit.minLimit! * double.parse(selectSenderWallet.value!.currency.rate);
    limitMax.value =
        limit.maxLimit! * double.parse(selectSenderWallet.value!.currency.rate);
  }
}
