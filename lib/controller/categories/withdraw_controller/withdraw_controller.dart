import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/model/categories/send_money/banlst.dart';
import 'package:qrpay/backend/model/categories/send_money/validated_bank_user_model.dart';
import 'package:qrpay/backend/model/categories/withdraw/flutterwave_account_cheack_model.dart';
import 'package:qrpay/backend/services/safehaven/safehaven_servce.dart';
import 'package:qrpay/backend/utils/custom_snackbar.dart';
import 'package:qrpay/views/categories/withdraw/withdraw_preview_screen.dart';

import '../../../backend/model/categories/withdraw/flutter_wave_banks_branch_model.dart';
import '../../../backend/model/categories/withdraw/flutter_wave_banks_model.dart';
import '../../../backend/model/categories/withdraw/money_out_manual_insert_model.dart';
import '../../../backend/model/categories/withdraw/money_out_payment_getway_model.dart';
import '../../../backend/model/categories/withdraw/withdraw_flutterwave_insert_model.dart';
import '../../../backend/model/common/common_success_model.dart';
import '../../../backend/model/wallets/wallets_model.dart';
import '../../../backend/services/api_endpoint.dart';
import '../../../backend/services/api_services.dart';
import '../../../backend/utils/logger.dart';
import '../../../backend/utils/request_process.dart';
import '../../../language/english.dart';
import '../../../model/id_type_model.dart';
import '../../../routes/routes.dart';
import '../../../utils/custom_color.dart';
import '../../../utils/custom_style.dart';
import '../../../utils/dimensions.dart';
import '../../../utils/size.dart';
import '../../../widgets/inputs/manual_payment_image_widget_for_money_out.dart';
import '../../../widgets/inputs/primary_input_filed.dart';
import '../../../widgets/payment_link/custom_drop_down.dart';
import '../../../widgets/text_labels/custom_title_heading_widget.dart';
import '../../wallets/wallets_controller.dart';

final log = logger(WithdrawController);

class WithdrawController extends GetxController {
  final amountTextController = TextEditingController();
  final amountPayableController = TextEditingController();
  final beneficiaryNameController = TextEditingController();
  final walletsController = Get.find<WalletsController>();
  List<String> totalAmount = [];
  String? otp;


  // RxString selectCurrency = 'USD'.obs;
  // RxString selectWallet = 'Paypal'.obs;
  RxString currencyWalletCode = "".obs;

  List<TextEditingController> inputFieldControllers = [];
  RxList inputFields = [].obs;
  List<String> listImagePath = [];
  List<String> listFieldName = [];
  RxBool hasFile = false.obs;
  RxBool isBranch = false.obs;
  final selectedIDType = "".obs;
  List<IdTypeModel> idTypeList = [];

  RxString selectedCurrencyAlias = "".obs;
  RxString selectedCurrencyName = "Select Method".obs;
  RxString selectedCurrencyType = "".obs;
  RxString selectedGatewaySlug = "".obs;
  RxString gatewayTrx = "".obs;
  RxInt selectedCurrencyId = 0.obs;
  RxDouble fixedCharge = 0.0.obs;
  RxDouble fee = 0.0.obs;
  RxDouble min = 0.0.obs;
  RxDouble max = 0.0.obs;
  RxDouble minLimit = 0.0.obs;
  RxDouble maxLimit = 0.0.obs;
  RxDouble percentCharge = 0.0.obs;
  RxDouble gateWayCurrencyRate = 0.0.obs;

  String enteredAmount = "";
  String transferFeeAmount = "";
  String totalCharge = "";
  String youWillGet = "";
  String payableAmount = "";
  RxInt crypto = 0.obs;

  List<Currency> currencyList = [];

  RxDouble exchangeRate = 0.0.obs;

  /// >>> Flutter
  RxString selectFlutterWaveBankName = "".obs;
  RxString selectFlutterWaveBankCode = "".obs;
  RxInt selectFlutterWaveBankId = 0.obs;
  Rxn<MainUserWallet> selectMainWallet = Rxn<MainUserWallet>();
  List<MainUserWallet> walletsList = [];

  // branch
  RxString selectFlutterWaveBankBranchName = "".obs;
  RxString selectFlutterWaveBankBranchCode = "".obs;

  List<BankInfos> bankInfoList = [];
  List<BankBranch> bankBranchInfoList = [];
  BankListModel _bankListModel = BankListModel();
  BankListModel get bankListModel => _bankListModel;
  Rx<List<Banks>> banksModel = Rx<List<Banks>>([]);
  ValidatedBankUserModel validatedBankUserModel = ValidatedBankUserModel();
  late CommonSuccessModel safehavenSuccessModel;
  final accountNumberController = TextEditingController();
  final bankNameController = TextEditingController();
  final branchNameController = TextEditingController();
  final bankNameSearchController = TextEditingController();
  final branchNameSearchController = TextEditingController();
  final remarTextController = TextEditingController();

  Rx<List<BankInfos>> foundChapter = Rx<List<BankInfos>>([]);
  Rx<List<BankBranch>> branch = Rx<List<BankBranch>>([]);

  RxBool isBranchSearchEnable = false.obs;

  @override
  void dispose() {
    amountTextController.dispose();

    super.dispose();
  }

  @override
  void onInit() {
    print('🚀 WithdrawController onInit called');
    amountTextController.text = '0.0';
    print('💰 Amount controller initialized with: ${amountTextController.text}');
    getWithdrawInfoData();
    super.onInit();
  }

  void setOtp(String v) {
    otp = v;
    update();
  }

  // ---------------------------- AddMoneyPaymentGatewayModel ------------------
  // api loading process indicator variable
  final _isLoading = false.obs;

  bool get isLoading => _isLoading.value;

  WithdrawInfoModel _moneyOutPaymentGatewayModel = WithdrawInfoModel();

  WithdrawInfoModel get moneyOutPaymentGatewayModel =>
      _moneyOutPaymentGatewayModel;

  // --------------------------- Api function ----------------------------------
  // get moneyOutPaymentGateway data function
  // Future<WithdrawInfoModel> getWithdrawInfoData() async {
  //   _isLoading.value = true;
  //   update();

  //   await ApiServices.withdrawInfoAPi().then((value) {
  //     _moneyOutPaymentGatewayModel = value!;

  //     currencyWalletCode.value = _moneyOutPaymentGatewayModel
  //         .data!.gateways.first.currencies.first.currencyCode;

  //     for (var gateways in _moneyOutPaymentGatewayModel.data!.gateways) {
  //       for (var currency in gateways.currencies) {
  //         currencyList.add(
  //           Currency(
  //             id: currency.id,
  //             paymentGatewayId: currency.paymentGatewayId,
  //             name: currency.name,
  //             alias: currency.alias,
  //             currencyCode: currency.currencyCode,
  //             currencySymbol: currency.currencySymbol,
  //             minLimit: currency.minLimit,
  //             maxLimit: currency.maxLimit,
  //             percentCharge: currency.percentCharge,
  //             fixedCharge: currency.fixedCharge,
  //             rate: currency.rate,
  //             createdAt: currency.createdAt,
  //             updatedAt: currency.updatedAt,
  //             type: currency.type,
  //             image: currency.image,
  //             crypto: currency.crypto,
  //           ),
  //         );
  //       }
  //     }

  //     Currency currency =
  //         _moneyOutPaymentGatewayModel.data!.gateways.first.currencies.first;
  //     Gateway gateway = _moneyOutPaymentGatewayModel.data!.gateways.first;

  //     selectedCurrencyAlias.value = currency.alias;
  //     selectedCurrencyType.value = currency.type;
  //     selectedGatewaySlug.value = gateway.slug;
  //     selectedCurrencyId.value = currency.id;
  //     selectedCurrencyName.value = currency.name;
  //     crypto.value = currency.crypto;
  //     // currencyCode.value = currency.currencyCode;

  //     gateWayCurrencyRate.value = currency.rate.toDouble();

  //     /// wrong function
  //     // fee.value = currency.fixedCharge.toDouble();
  //     // min.value = currency.minLimit.toDouble() / gateWayCurrencyRate.value;
  //     // max.value = currency.maxLimit.toDouble() / gateWayCurrencyRate.value;
  //     // percentCharge.value = currency.percentCharge.toDouble();

  //     min.value = currency.minLimit.toDouble();
  //     max.value = currency.maxLimit.toDouble();
  //     fixedCharge.value = currency.fixedCharge.toDouble();
  //     percentCharge.value = currency.percentCharge.toDouble();

  //     //Base Currency
  //     selectMainWallet.value =
  //         walletsController.walletsInfoModel.data?.userWallets.first;
  //     for (var element
  //         in walletsController.walletsInfoModel.data!.userWallets) {
  //       walletsList.add(
  //         MainUserWallet(
  //           balance: element.balance,
  //           currency: element.currency,
  //           status: element.status,
  //         ),
  //       );
  //     }
  //     updateExchangeRate();

  //     update();
  //   }).catchError((onError) {
  //     log.e(onError);
  //   });

  //   _isLoading.value = false;
  //   update();
  //   return _moneyOutPaymentGatewayModel;
  // }


// FIXED WITHDRAW CONTROLLER METHOD
 // UPDATED CONTROLLER METHOD - Handle nullable currency fields
  Future<WithdrawInfoModel?> getWithdrawInfoData() async {
    _isLoading.value = true;
    update();

    try {
      print('🔄 Starting withdraw info API call...');

      await ApiServices.withdrawInfoAPi().then((value) {
        print(
            '📡 API Response received: ${value != null ? "Success" : "Null"}');

        if (value == null) {
          print('❌ API returned null value');
          CustomSnackBar.error('No withdrawal information available');
          return;
        }

        _moneyOutPaymentGatewayModel = value;
        print('✅ Model assigned successfully');

        if (_moneyOutPaymentGatewayModel.data == null) {
          print('❌ Model data is null');
          CustomSnackBar.error('Invalid withdrawal data received');
          return;
        }

        if (_moneyOutPaymentGatewayModel.data!.gateways.isEmpty) {
          print('❌ No gateways available');
          CustomSnackBar.error('No payment gateways available');
          return;
        }

        Gateway firstGateway =
            _moneyOutPaymentGatewayModel.data!.gateways.first;
        if (firstGateway.currencies.isEmpty) {
          print('❌ No currencies available in first gateway');
          CustomSnackBar.error('No currencies available');
          return;
        }

        Currency firstCurrency = firstGateway.currencies.first;

        // ✅ Safe assignment with null checks
        currencyWalletCode.value = firstCurrency.currencyCode;
        print('💰 Currency code set: ${currencyWalletCode.value}');

        // Clear existing list before adding new items
        currencyList.clear();

        print(
            '🔄 Processing ${_moneyOutPaymentGatewayModel.data!.gateways.length} gateways...');

        for (var gateway in _moneyOutPaymentGatewayModel.data!.gateways) {
          print('🏦 Processing gateway: ${gateway.name}');

          for (var currency in gateway.currencies) {
            print('💱 Processing currency: ${currency.name}');
            print('💲 Currency symbol: ${currency.currencySymbol ?? "null"}');
            print('🖼️ Currency image: ${currency.image ?? "null"}');

            // ✅ No need for additional null checks since model handles them
            currencyList.add(currency);
          }
        }

        print('✅ Processed ${currencyList.length} currencies');

        // ✅ Safe assignment of selected values
        selectedCurrencyAlias.value = firstCurrency.alias;
        selectedCurrencyType.value = firstCurrency.type;
        selectedGatewaySlug.value = firstGateway.slug;
        selectedCurrencyId.value = firstCurrency.id;
        selectedCurrencyName.value = firstCurrency.name;
        crypto.value = firstCurrency.crypto;

        print('🔧 Selected currency: ${selectedCurrencyName.value}');
        print('🔧 Selected gateway: ${selectedGatewaySlug.value}');
        print(
            '🔧 Currency symbol: ${firstCurrency.currencySymbol ?? "No symbol"}');

        // ✅ Direct assignment since model handles conversion
        gateWayCurrencyRate.value = firstCurrency.rate;
        min.value = firstCurrency.minLimit;
        max.value = firstCurrency.maxLimit;
        fixedCharge.value = firstCurrency.fixedCharge;
        percentCharge.value = firstCurrency.percentCharge;

        print('💵 Rate: ${gateWayCurrencyRate.value}');
        print('📊 Min: ${min.value}, Max: ${max.value}');
        print(
            '💸 Fixed: ${fixedCharge.value}, Percent: ${percentCharge.value}');

        // Check wallets controller and its data
        if (walletsController.walletsInfoModel.data?.userWallets == null) {
          print('❌ User wallets data is null');
          CustomSnackBar.error('Wallet information not available');
          return;
        }

        if (walletsController.walletsInfoModel.data!.userWallets.isEmpty) {
          print('❌ No user wallets available');
          CustomSnackBar.error('No wallets available');
          return;
        }

        // ✅ Safe wallet assignment
        selectMainWallet.value =
            walletsController.walletsInfoModel.data!.userWallets.first;
        print('👛 Main wallet selected: ${selectMainWallet.value!.currency}');

        // Clear existing wallets before adding new ones
        walletsList.clear();

        for (var element
            in walletsController.walletsInfoModel.data!.userWallets) {
          walletsList.add(
            MainUserWallet(
              balance: element.balance ?? 0.0,
              currency: element.currency ,
              status: element.status ?? 0,
            ),
          );
        }

        print('✅ Processed ${walletsList.length} wallets');

        updateExchangeRate();
        print('🔄 Exchange rate updated');

        update();
        print('✅ Controller updated successfully');
      }).catchError((onError) {
        print('❌ API Error caught: $onError');
        log.e('Withdraw info API error: $onError');
        CustomSnackBar.error('Failed to load withdrawal information');
      });
    } catch (e) {
      print('❌ Exception in getWithdrawInfoData: $e');
      log.e('Exception in getWithdrawInfoData: $e');
      CustomSnackBar.error('An error occurred while loading withdrawal data');
    }

    _isLoading.value = false;
    update();
    print('🏁 getWithdrawInfoData completed');

    return _moneyOutPaymentGatewayModel;
  }

  // ---------------------------- Get Flutterwave banks ------------------
  late FlutterWaveBanksModel _flutterWaveBanksModel;

  FlutterWaveBanksModel get flutterWaveBanksModel => _flutterWaveBanksModel;

  // --------------------------- Api function ----------------------------------
  // get flutter Wave Banks data function
  Future<FlutterWaveBanksModel> getFlutterWaveBanks() async {
    _isLoading.value = true;
    update();

    await ApiServices.getFlutterWaveBanksApi(
      withdrawFlutterwaveInsertModel.data.paymentInformations.trx,
    ).then((value) {
      _flutterWaveBanksModel = value!;
      for (var element in _flutterWaveBanksModel.data.bankInfo) {
        bankInfoList.add(
          BankInfos(
            code: element.code,
            id: element.id,
            name: element.name,
          ),
        );
      }
      foundChapter.value = _flutterWaveBanksModel.data.bankInfo;
      selectFlutterWaveBankName.value =
          _flutterWaveBanksModel.data.bankInfo.first.name;
      bankNameController.text = _flutterWaveBanksModel.data.bankInfo.first.name;
      bankCode.value = _flutterWaveBanksModel.data.bankInfo.first.name;

      selectFlutterWaveBankCode.value =
          _flutterWaveBanksModel.data.bankInfo.first.code;
      selectFlutterWaveBankId.value =
          _flutterWaveBanksModel.data.bankInfo.first.id;
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    _isLoading.value = false;
    update();
    return _flutterWaveBanksModel;
  }

  final _isInsertLoading = false.obs;

  bool get isInsertLoading => _isInsertLoading.value;

  late WithdrawManualInsertModel _moneyOutManualInsertModel;

  WithdrawManualInsertModel get moneyOutManualInsertModel =>
      _moneyOutManualInsertModel;

  // --------------------------- Api function ----------------------------------
  // Manual Payment Get Gateway process function
  Future<WithdrawManualInsertModel> manualPaymentGetGatewaysProcess(bool autoFill) async {
    _isInsertLoading.value = true;
    inputFields.clear();
    listImagePath.clear();
    listFieldName.clear();
    inputFieldControllers.clear();
    update();

    Map<String, dynamic> inputBody = {
      'amount': amountTextController.text,
      'gateway': selectedCurrencyAlias.value,
      'currency': selectMainWallet.value!.currency.code,
    };

    await ApiServices.withdrawManualInsertApi(body: inputBody).then((value) {
      _moneyOutManualInsertModel = value!;

      final previewData = _moneyOutManualInsertModel.data.paymentInformation;
      enteredAmount = previewData.requestAmount;
      transferFeeAmount = previewData.totalCharge;
      totalCharge = previewData.totalCharge;
      youWillGet = previewData.willGet;
      payableAmount = previewData.requestAmount;

      //-------------------------- Process inputs start ------------------------
      final data = _moneyOutManualInsertModel.data.inputFields;

      for (int item = 0; item < data.length; item++) {
        // make the dynamic controller
        var textEditingController = TextEditingController();
        inputFieldControllers.add(textEditingController);

        // make dynamic input widget
        if (data[item].type.contains('file')) {
          hasFile.value = true;
          inputFields.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: ManualPaymentImageWidgetForMoneyOut(
                labelName: data[item].label,
                fieldName: data[item].name,
              ),
            ),
          );
        } else if (data[item].type.contains('text') ||
            data[item].type.contains('textarea')) {
          inputFields.add(
            Column(
              children: [
                PrimaryInputWidget(
                  paddings: EdgeInsets.only(
                      left: Dimensions.widthSize,
                      right: Dimensions.widthSize,
                      top: Dimensions.heightSize * 0.5),
                  controller: inputFieldControllers[item],
                  label: data[item].label,
                  hint: data[item].label,
                  isValidator: data[item].required,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(
                        int.parse(data[item].validation.max.toString())),
                  ],
                ),
              ],
            ),
          );
        } else if (data[item].type.contains('select')) {
          hasFile.value = true;
          selectedIDType.value = data[item].validation.options.first.toString();
          inputFieldControllers[item].text = selectedIDType.value;
          for (var element in data[item].validation.options) {
            idTypeList.add(IdTypeModel(element, element));
          }
          inputFields.add(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(() => CustomDropDown<IdTypeModel>(
                    items: idTypeList,
                    title: data[item].label,
                    hint: selectedIDType.value.isEmpty
                        ? Strings.selectType
                        : selectedIDType.value,
                    onChanged: (value) {
                      selectedIDType.value = value!.title;
                    },
                    padding: EdgeInsets.symmetric(
                      horizontal: Dimensions.paddingHorizontalSize * 0.25,
                    ),
                    titleTextColor:
                        CustomColor.primaryLightTextColor.withOpacity(.2),
                    borderEnable: true,
                    dropDownFieldColor: Colors.transparent,
                    dropDownIconColor:
                        CustomColor.primaryLightTextColor.withOpacity(.2))),
                verticalSpace(Dimensions.marginBetweenInputBox * .8),
              ],
            ),
          );
        }
      }

      //-------------------------- Process inputs end --------------------------
      _isInsertLoading.value = false;
      goToAddMoneyPreviewScreen(autoFill);
      update();
    }).catchError((onError) {
      _isInsertLoading.value = false;
      log.e(onError);
    });

    update();
    return _moneyOutManualInsertModel;
  }

  late WithdrawFlutterWaveInsertModel _withdrawFlutterwaveInsertModel;

  WithdrawFlutterWaveInsertModel get withdrawFlutterwaveInsertModel =>
      _withdrawFlutterwaveInsertModel;

  // Automatic Payment Get Gateway process function
  Future<WithdrawFlutterWaveInsertModel>
      automaticPaymentFlutterwaveInsertProcess(bool autoFill) async {
    _isInsertLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      'amount': amountTextController.text,
      'gateway': selectedCurrencyAlias.value,
      'currency': selectMainWallet.value!.currency.code,
    };

    await ApiServices.withdrawAutomaticFluuerwaveInsertApi(body: inputBody)
        .then((value) {
      _withdrawFlutterwaveInsertModel = value!;

      final previewData =
          _withdrawFlutterwaveInsertModel.data.paymentInformations;
      enteredAmount = previewData.requestAmount;
      transferFeeAmount = previewData.totalCharge;
      totalCharge = previewData.totalCharge;
      youWillGet = previewData.willGet;
      payableAmount = previewData.payable;
      getFlutterWaveBanks()
          .then((value) => getFlutterWaveBanksBranch())
          .then((v) {
        goToAddMoneyPreviewScreen(autoFill);
        _isInsertLoading.value = false;
      });
      update();
    }).catchError((onError) {
      _isInsertLoading.value = false;
      log.e(onError);
    });

    update();
    return _withdrawFlutterwaveInsertModel;
  }

  // ---------------------------- safehavenPaymentProcess -------------------------
  Future<WithdrawFlutterWaveInsertModel>
      automaticPaymentSafeHavenInsertProcess(bool autoFill) async {
    _isInsertLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      'amount': amountTextController.text,
      'gateway': selectedCurrencyAlias.value,
      'currency': selectMainWallet.value!.currency.code,
    };

    await SafehavenServices.withdrawSafeHavenApi(body: inputBody).then((value) {
      _withdrawFlutterwaveInsertModel = value!;

      final previewData =
          _withdrawFlutterwaveInsertModel.data.paymentInformations;
      enteredAmount = previewData.requestAmount;
      transferFeeAmount = previewData.totalCharge;
      totalCharge = previewData.totalCharge;
      youWillGet = previewData.willGet;
      payableAmount = previewData.payable;
      amountPayableController.text = previewData.payable;
      isBranch.value = _withdrawFlutterwaveInsertModel.data.branchAvailable;

      getSafeHavenBanks().then((v) {
        goToAddMoneyPreviewScreen(autoFill);
        _isInsertLoading.value = false;
      });
      update();
    }).catchError((onError) {
      _isInsertLoading.value = false;
      log.e(onError);
    });

    update();
    return _withdrawFlutterwaveInsertModel;
  }

  Future<BankListModel> getSafeHavenBanks() async {
    _isLoading.value = true;
    update();

    await SafehavenServices.getBansSafeHavenApi().then((value) {
      _bankListModel = value!;
      banksModel.value = value.data!.banks!;

      update();
    }).catchError((onError) {
      log.e(onError);
    });

    _isLoading.value = false;
    update();
    return _bankListModel;
  }

  Future<ValidatedBankUserModel> validateAccountProcess() async {
    _isInsertLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      'account_number': accountNumberController.text,
      'bank_code': bankCode.value,
    };

    await SafehavenServices.confrmAccountSafeHavenApi(body: inputBody)
        .then((value) {
      validatedBankUserModel = value!;
      _isInsertLoading.value = false;

      update();
    }).catchError((onError) {
      _isInsertLoading.value = false;
      log.e(onError);
    });

    update();
    return validatedBankUserModel;
  }

  Future<CommonSuccessModel?> safeHavenWithdrawalProcess() async {
    _isLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      'account_number': accountNumberController.text,
      'bank_code': bankCode.value,
      'amount': amountTextController.text,
      'remark': remarTextController.text,
      'sessionID': sessionId.value,
      'pin': otp
    };

    try {
      final result = await SafehavenServices.sendMoneySafeHavenApi(body: inputBody);
      if (result != null) {
        safehavenSuccessModel = result;
        _isLoading.value = false;
        update();
        return safehavenSuccessModel;
      }
    } catch (error) {
      _isLoading.value = false;
      log.e('Withdrawal error: $error');
      // Error is already shown via CustomSnackBar in the service
      update();
    }

    _isLoading.value = false;
    update();
    return null;
  }
  // ---------------------------- manualPaymentProcess -------------------------

  final _isConfirmManualLoading = false.obs;

  bool get isConfirmManualLoading => _isConfirmManualLoading.value;

  late CommonSuccessModel _manualPaymentConfirmModel;

  CommonSuccessModel get manualPaymentConfirmModel =>
      _manualPaymentConfirmModel;

  Future<CommonSuccessModel> manualPaymentProcess() async {
    _isConfirmManualLoading.value = true;
    Map<String, String> inputBody = {
      'trx': moneyOutManualInsertModel.data.paymentInformation.trx,
    };

    final data = moneyOutManualInsertModel.data.inputFields;

    for (int i = 0; i < data.length; i += 1) {
      if (data[i].type != 'file') {
        inputBody[data[i].name] = inputFieldControllers[i].text;
        debugPrint("----------------------");
        debugPrint(listFieldName.toString());
        debugPrint(data[i].name);
      }
    }

    await ApiServices.manualPaymentConfirmApiForWithdraw(
            body: inputBody, fieldList: listFieldName, pathList: listImagePath)
        .then((value) {
      _manualPaymentConfirmModel = value!;
      _isConfirmManualLoading.value = false;
      update();
    }).catchError((onError) {
      log.e(onError);
    });
    _isConfirmManualLoading.value = false;
    update();
    return _manualPaymentConfirmModel;
  }

  Future<CommonSuccessModel> flutterwavePaymentProcess() async {
    _isConfirmManualLoading.value = true;
    Map<String, String> inputBody = {
      'trx': withdrawFlutterwaveInsertModel.data.paymentInformations.trx,
      'bank_name': bankCode.value,
      'account_number': accountNumberController.text,
      'beneficiary_name': beneficiaryNameController.text,
      'branch_code': selectFlutterWaveBankBranchCode.value,
    };

    await ApiServices.withdrawFluuerwaveConfirmApiApi(body: inputBody)
        .then((value) {
      _manualPaymentConfirmModel = value!;

      update();
    }).catchError((onError) {
      log.e(onError);
    });
    _isConfirmManualLoading.value = false;
    update();
    return _manualPaymentConfirmModel;
  }

  goToAddMoneyPreviewScreen(bool autoFill) {
       Get.to(() =>
              
               WithdrawPreviewScreen(autoFill: autoFill));
    // Get.toNamed(Routes.withdrawPreviewScreen);
  }

  goToAddMoneyCongratulationScreen() {
    Get.toNamed(Routes.addFundPreviewScreen);
  }

  RxString selectItem = ''.obs;
  List<String> keyboardItemList = [
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
    '.',
    '0',
    '<'
  ];

  inputItem(int index) {
    return InkWell(
      overlayColor: WidgetStateProperty.all(Colors.transparent),
      onLongPress: () {
        if (index == 11) {
          if (totalAmount.isNotEmpty) {
            totalAmount.clear();
            amountTextController.text = totalAmount.join('');
          } else {
            return;
          }
        }
      },
      onTap: () {
        if (index == 11) {
          if (totalAmount.isNotEmpty) {
            totalAmount.removeLast();
            amountTextController.text = totalAmount.join('');
          } else {
            return;
          }
        } else {
          if (totalAmount.contains('.') && index == 9) {
            return;
          } else {
            totalAmount.add(keyboardItemList[index]);
            amountTextController.text = totalAmount.join('');
            debugPrint(totalAmount.join(''));
          }
        }
      },
      child: Center(
        child: CustomTitleHeadingWidget(
          text: keyboardItemList[index],
          style: Get.isDarkMode
              ? CustomStyle.darkHeading2TextStyle.copyWith(
                  fontSize: Dimensions.headingTextSize3 * 2,
                )
              : CustomStyle.darkHeading2TextStyle.copyWith(
                  color: CustomColor.primaryLightColor,
                  fontSize: Dimensions.headingTextSize3 * 2,
                ),
        ),
      ),
    );
  }

  RxBool isSearchEnable = false.obs;
  RxBool isButtonEnable = false.obs;
  RxString bankCode = "".obs;
  RxString sessionId = "".obs;

  void filterTransaction(String? value) {
    List<BankInfos> results = [];
    if (value!.isEmpty) {
      results = _flutterWaveBanksModel.data.bankInfo;
    } else {
      results = _flutterWaveBanksModel.data.bankInfo
          .where((element) => element.name
              .toString()
              .toLowerCase()
              .contains(value.toLowerCase()))
          .toList();
    }

    if (results.isEmpty) {
      foundChapter.value = [
        BankInfos(name: Strings.noBankFound, id: 0, code: ''),
      ];
    } else {
      foundChapter.value = results;
    }
  }

  void filterBan(String? value) {
    List<Banks> results = [];
    if (value!.isEmpty) {
      results = _bankListModel.data!.banks!;
    } else {
      results = _bankListModel.data!.banks!
          .where((element) => element.name
              .toString()
              .toLowerCase()
              .contains(value.toLowerCase()))
          .toList();
    }

    if (results.isEmpty) {
      banksModel.value = [
        Banks(
          name: Strings.noBankFound,
        ),
      ];
    } else {
      banksModel.value = results;
    }
  }

  late FlutterwaveAccountCheckModel _flutterwaveAccountCheckModel;

  FlutterwaveAccountCheckModel get flutterwaveAccountCheckModel =>
      _flutterwaveAccountCheckModel;

  Future<FlutterwaveAccountCheckModel> cheackUser(value) async {
    // _isConfirmManualLoading.value = true;
    Map<String, String> inputBody = {
      // 'trx': withdrawFlutterwaveInsertModel.data.paymentInformations.trx,
      'bank_name': bankCode.value,
      'account_number': accountNumberController.text,
    };

    await ApiServices.flutterwaveAccountCheackerApi(body: inputBody)
        .then((value) {
      _flutterwaveAccountCheckModel = value!;

      isButtonEnable.value = true;
      CustomSnackBar.success(
          "Hello ${_flutterwaveAccountCheckModel.data.bankInfo.accountName}");
      update();
    }).catchError((onError) {
      isButtonEnable.value = false;
      log.e(onError);
    });
    // _isConfirmManualLoading.value = false;
    update();
    return _flutterwaveAccountCheckModel;
  }

  updateExchangeRate() {
    exchangeRate.value =
        gateWayCurrencyRate.value / selectMainWallet.value!.currency.rate;
    updateLimit();
  }

  updateLimit() {
    fee.value = fixedCharge.value / exchangeRate.value;
    minLimit.value = min.value / exchangeRate.value;
    maxLimit.value = max.value / exchangeRate.value;
  }

  final _isBranchLoading = false.obs;
  bool get isBranchLoading => _isBranchLoading.value;

  late BankBranchesModel _bankBranchesModel;
  BankBranchesModel get bankBranchesModel => _bankBranchesModel;

  Future<BankBranchesModel?> getFlutterWaveBanksBranch() async {
    return RequestProcess().request<BankBranchesModel>(
      fromJson: BankBranchesModel.fromJson,
      apiEndpoint:
          "${ApiEndpoint.flutterWaveBanksBranchURL}trx=${withdrawFlutterwaveInsertModel.data.paymentInformations.trx}&bank_id=${selectFlutterWaveBankId.value}",
      isLoading: _isBranchLoading,
      onSuccess: (value) {
        _bankBranchesModel = value!;
        var data = _bankBranchesModel.data.bankBranches;
        branch.value = data;
        branchNameController.text = data.first.branchName;
        selectFlutterWaveBankBranchCode.value = data.first.branchCode;
      },
    );
  }

  void filterBranch(String? value) {
    List<BankBranch> results = [];
    if (value!.isEmpty) {
      results = _bankBranchesModel.data.bankBranches;
    } else {
      results = _bankBranchesModel.data.bankBranches
          .where((element) => element.branchName
              .toString()
              .toLowerCase()
              .contains(value.toLowerCase()))
          .toList();
    }

    if (results.isEmpty) {
      branch.value = [
        BankBranch(
          id: 1,
          branchCode: '',
          branchName: 'No Branch Found',
          swiftCode: '',
          bic: '',
          bankId: 1,
        ),
      ];
    } else {
      branch.value = results;
    }
  }
}
