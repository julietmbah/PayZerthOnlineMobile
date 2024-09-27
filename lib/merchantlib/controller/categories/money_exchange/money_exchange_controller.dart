import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:qrpay/merchantlib/backend/model/categories/money_exchange/money_exchange_info_model.dart';
import 'package:qrpay/merchantlib/backend/model/common/common_success_model.dart';
import 'package:qrpay/merchantlib/backend/model/wallets/wallets_model.dart';
import 'package:qrpay/merchantlib/backend/services/money_exchange_api_services.dart';

import '../../wallets/wallets_controller.dart';

class MoneyExchangeController extends GetxController
    with MoneyExchangeApiServices {
  final walletsController = Get.find<WalletsController>();

  final exchangeFromAmountController = TextEditingController();
  final exchangeToAmountController = TextEditingController();

  @override
  void onInit() {
    getMoneyExchangeInfoData();
    super.onInit();
  }

  RxDouble fee = 0.0.obs;
  RxDouble limitMin = 0.0.obs;
  RxDouble limitMax = 0.0.obs;
  RxDouble percentCharge = 0.0.obs;
  RxDouble fixedCharge = 0.0.obs;
  RxDouble rate = 0.0.obs;
  RxDouble totalFee = 0.0.obs;

  RxDouble exchangeRate = 0.0.obs;

  String enteredAmount = "";
  String transferFeeAmount = "";
  String totalCharge = "";
  String youWillGet = "";
  String payableAmount = "";
  RxString checkUserMessage = "".obs;
  RxBool isValidUser = false.obs;

  Rxn<UserWallet> selectFromWallet = Rxn<UserWallet>();
  Rxn<UserWallet> selectToWallet = Rxn<UserWallet>();
  List<UserWallet> walletsList = [];

  final _isLoading = false.obs;
  bool get isLoading => _isLoading.value;

  final _isMoneyExchangeLoading = false.obs;
  bool get isMoneyExchangeLoading => _isMoneyExchangeLoading.value;

  /// Request money info process API
  late MoneyExchangeInfoModel _moneyExchangeInfoModel;
  MoneyExchangeInfoModel get moneyExchangeInfoModel => _moneyExchangeInfoModel;

  Future<MoneyExchangeInfoModel> getMoneyExchangeInfoData() async {
    _isLoading.value = true;
    update();

    await getMoneyExchangeInfoProcessApi().then((value) {
      _moneyExchangeInfoModel = value!;
      // Get wallet information
      selectFromWallet.value =
          walletsController.walletsInfoModel.data.userWallets.first;

      // Automatically select a different wallet for selectToWallet
      selectToWallet.value = walletsController.walletsInfoModel.data.userWallets
          .firstWhere((wallet) => wallet != selectFromWallet.value);

      for (var element in walletsController.walletsInfoModel.data.userWallets) {
        walletsList.add(
          UserWallet(
            balance: element.balance,
            currency: element.currency,
            status: element.status,
          ),
        );
      }

      limitMin.value =
          double.parse(_moneyExchangeInfoModel.data.charges.minLimit);
      limitMax.value =
          double.parse(_moneyExchangeInfoModel.data.charges.maxLimit);

      percentCharge.value =
          double.parse(_moneyExchangeInfoModel.data.charges.percentCharge);
      rate.value = double.parse(_moneyExchangeInfoModel.data.baseCurrRate);

      fixedCharge.value =
          double.parse(_moneyExchangeInfoModel.data.charges.fixedCharge);
      updateExchangeRateWithToAmount();

      update();
    }).catchError((onError) {
      // log.e(onError);
    });

    _isLoading.value = false;
    update();
    return _moneyExchangeInfoModel;
  }

  late CommonSuccessModel _sendMoneyModel;
  CommonSuccessModel get sendMoneyModel => _sendMoneyModel;

  // ------------------------------API Function---------------------------------
  Future<CommonSuccessModel> moneyExchangeProcess(context) async {
    _isMoneyExchangeLoading.value = true;

    Map<String, dynamic> inputBody = {
      'exchange_from_amount': exchangeFromAmountController.text,
      'exchange_from_currency': selectFromWallet.value!.currency.code,
      'exchange_to_amount': exchangeToAmountController.text,
      'exchange_to_currency': selectToWallet.value!.currency.code,
    };
    update();

    await moneyExchangeSubmitProcess(body: inputBody).then((value) {
      _sendMoneyModel = value!;
      update();
    }).catchError((onError) {
      isValidUser.value = false;
      log.e(onError);
    });

    _isMoneyExchangeLoading.value = false;
    update();
    return _sendMoneyModel;
  }

  RxDouble getFee() {
    print(fixedCharge.value);
    // double value = fixedCharge.value / exchangeRate.value;
    double value =
        fixedCharge.value * double.parse(selectFromWallet.value!.currency.rate);
    _updateLimit();
    value = value +
        (double.parse(exchangeFromAmountController.text.isEmpty
                ? '0.0'
                : exchangeFromAmountController.text) *
            (percentCharge.value / 100));

    if (exchangeFromAmountController.text.isEmpty) {
      totalFee.value = 0.0;
    } else {
      totalFee.value = value;
    }
    debugPrint(totalFee.value.toStringAsPrecision(2));
    return totalFee;
  }

  void updateExchangeRateWithToAmount() {
    exchangeRate.value = double.parse(selectToWallet.value!.currency.rate) /
        double.parse(selectFromWallet.value!.currency.rate);
    double exchangeFromAmount = double.parse(
        exchangeFromAmountController.text.isEmpty
            ? "0.0"
            : exchangeFromAmountController.text);
    String amount =
        (exchangeFromAmount * exchangeRate.value).toStringAsFixed(2);

    exchangeToAmountController.text = amount;

    getFee();
  }

  void _updateLimit() {
    var limit = _moneyExchangeInfoModel.data.charges;
    limitMin.value = double.parse(limit.minLimit) *
        double.parse(selectFromWallet.value!.currency.rate);
    limitMax.value = double.parse(limit.maxLimit) *
        double.parse(selectFromWallet.value!.currency.rate);
  }
}
 
 
  