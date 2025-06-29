// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:qrpay/backend/model/categories/topup/ngn_topup_model.dart';
// import 'package:qrpay/backend/services/safehaven/safehaven_servce.dart';
// import 'package:qrpay/backend/utils/custom_snackbar.dart';
// import 'package:qrpay/backend/utils/logger.dart';
// import 'package:qrpay/routes/routes.dart';

// import '../../../backend/model/auth/registation/basic_data_model.dart';
// import '../../../backend/model/categories/topup/detect_operator_model.dart';
// import '../../../backend/model/categories/topup/topup_info_model.dart';
// import '../../../backend/model/common/common_success_model.dart';
// import '../../../backend/model/wallets/wallets_model.dart';
// import '../../../backend/services/api_services.dart';
// import '../../wallets/wallets_controller.dart';

// final log = logger(MobileTopupController);

// class MobileTopupController extends GetxController {
//   final walletsController = Get.find<WalletsController>();
//   RxString billMethodselected = "".obs;
//   RxString countryCode = ''.obs;
//   RxString isoCode = ''.obs;
//   RxInt selectedAmount = (-1).obs;

//   RxString type = "".obs;
//   // RxString selectTopUpType = "MANUAL".obs;
//   RxString selectTopUpType = "AUTOMATIC".obs;
//   List<String> billList = [];
//   List<String> topUpTypeList = ['AUTOMATIC', 'MANUAL'];
//   final mobileNumberController = TextEditingController();
//   final amountController = TextEditingController();
//   RxDouble fee = 0.0.obs;
//   RxDouble limitMin = 0.0.obs;
//   RxDouble limitMax = 0.0.obs;
//   RxDouble percentCharge = 0.0.obs;
//   RxDouble fixedCharge = 0.0.obs;
//   RxDouble rate = 0.0.obs;
//   RxDouble totalFee = 0.0.obs;
//   RxString baseCurrency = "".obs;

//   /// Automatic mobile top up
//   RxDouble operatorLimitMin = 0.0.obs;
//   RxDouble operatorLimitMax = 0.0.obs;
//   RxDouble operatorLocalLimitMin = 0.0.obs;
//   RxDouble operatorLocalLimitMax = 0.0.obs;
//   RxDouble operatorPercentCharge = 0.0.obs;
//   RxDouble operatorFixedCharge = 0.0.obs;
//   RxDouble operatorFee = 0.0.obs;
//   RxDouble operatorRate = 0.0.obs;
//   RxDouble operatorTotalFee = 0.0.obs;
//   RxString operatorCurrency = "".obs;
//   RxString operatorId = "".obs;
//   RxString serv = "".obs;
//   RxDouble exchangeRate = 0.0.obs;
//   RxString operatorSelected = "".obs;

//   RxBool isGettingOperator = false.obs;
//   Rxn<MainUserWallet> selectMainWallet = Rxn<MainUserWallet>();
//   List<MainUserWallet> walletsList = [];
//   @override
//   void onInit() async {
//     super.onInit();
//     // await getTopUpInfoData();
//   }

//   List<MainUserWallet>? get userWallets {
//     return walletsController.walletsInfoModel.data?.userWallets;
//   }

//   final _isLoading = false.obs;

//   bool get isLoading => _isLoading.value;

//   late TopUpInfoModel _topUpInfoData;
//   TopUpInfoModel get topUpInfoData => _topUpInfoData;

//   TopupNgnInfoModel _topupNgnInfoModel = TopupNgnInfoModel();
//   TopupNgnInfoModel get topupNgnInfoModel => _topupNgnInfoModel;

//   // --------------------------- Api function ----------------------------------
//   // get bill pay data function
//   Future<TopUpInfoModel> getTopUpInfoData() async {
//     _isLoading.value = true;
//     update();

//     await ApiServices.topupInfoApi().then((value) {
//       _topUpInfoData = value!;
//       getBasicData();

//       // Get wallet information
//       selectMainWallet.value =
//           walletsController.walletsInfoModel.data?.userWallets.first;
//       for (var element
//           in walletsController.walletsInfoModel.data!.userWallets) {
//         walletsList.add(
//           MainUserWallet(
//             balance: element.balance,
//             currency: element.currency,
//             status: element.status,
//           ),
//         );
//       }
//       baseCurrency.value = _topUpInfoData.data.baseCurr;
//       limitMin.value = _topUpInfoData.data.topupCharge.minLimit;
//       limitMax.value = _topUpInfoData.data.topupCharge.maxLimit;
//       percentCharge.value = _topUpInfoData.data.topupCharge.percentCharge;
//       fixedCharge.value = _topUpInfoData.data.topupCharge.fixedCharge;
//       rate.value = _topUpInfoData.data.baseCurrRate;

//       billMethodselected.value = _topUpInfoData.data.topupTypes.first.name;
//       for (var element in _topUpInfoData.data.topupTypes) {
//         billList.add(element.name);
//       }
//       update();
//     }).catchError((onError) {
//       log.e(onError);
//     });

//     // _isLoading.value = false;
//     update();
//     return _topUpInfoData;
//   }

//   Future<TopUpInfoModel> updateTopUpInfoData(
//       {required MainUserWallet mainUserWallet}) async {
//     _isLoading.value = true;
//     update();

//     await ApiServices.topupInfoApi(mainUserWallet: mainUserWallet)
//         .then((value) async {
//       _topUpInfoData = value!;
//       await getBasicData();

//       // Get wallet information
//       selectMainWallet.value =
//           walletsController.walletsInfoModel.data?.userWallets.first;
//       for (var element
//           in walletsController.walletsInfoModel.data!.userWallets) {
//         walletsList.add(
//           MainUserWallet(
//             balance: element.balance,
//             currency: element.currency,
//             status: element.status,
//           ),
//         );
//       }
//       baseCurrency.value = _topUpInfoData.data.baseCurr;
//       limitMin.value = _topUpInfoData.data.topupCharge.minLimit;
//       limitMax.value = _topUpInfoData.data.topupCharge.maxLimit;
//       percentCharge.value = _topUpInfoData.data.topupCharge.percentCharge;
//       fixedCharge.value = _topUpInfoData.data.topupCharge.fixedCharge;
//       rate.value = _topUpInfoData.data.baseCurrRate;

//       billMethodselected.value = _topUpInfoData.data.topupTypes.first.name;
//       for (var element in _topUpInfoData.data.topupTypes) {
//         billList.add(element.name);
//       }
//       update();
//     }).catchError((onError) {
//       log.e(onError);
//     });

//     // _isLoading.value = false;
//     update();
//     return _topUpInfoData;
//   }

//   Future<TopupNgnInfoModel> updateNgnTopUpInfoData() async {
//     _isLoading.value = true;
//     update();

//     await SafehavenServices.ngnTopupInfoApi().then((value) async {
//       _topupNgnInfoModel = value!;
//       await getNgnBasicData();

//       // Get wallet information
//       selectMainWallet.value =
//           walletsController.walletsInfoModel.data?.userWallets.first;
//       for (var element
//           in walletsController.walletsInfoModel.data!.userWallets) {
//         walletsList.add(
//           MainUserWallet(
//             balance: element.balance,
//             currency: element.currency,
//             status: element.status,
//           ),
//         );
//       }
//       baseCurrency.value = _topUpInfoData.data.baseCurr;
//       limitMin.value = _topUpInfoData.data.topupCharge.minLimit;
//       limitMax.value = _topUpInfoData.data.topupCharge.maxLimit;
//       percentCharge.value = _topUpInfoData.data.topupCharge.percentCharge;
//       fixedCharge.value = _topUpInfoData.data.topupCharge.fixedCharge;
//       rate.value = _topUpInfoData.data.baseCurrRate;

//       billMethodselected.value = _topUpInfoData.data.topupTypes.first.name;
//       for (var element in _topUpInfoData.data.topupTypes) {
//         billList.add(element.name);
//       }
//       update();
//     }).catchError((onError) {
//       log.e(onError);
//     });

//     // _isLoading.value = false;
//     update();
//     return _topupNgnInfoModel;
//   }

//   late BasicDataModel _basicDataModel;

//   BasicDataModel get basicDataModel => _basicDataModel;

//   Future<BasicDataModel> getNgnBasicData() async {
//     update();

//     // calling  from api service
//     await ApiServices.basicData().then((value) {
//       _basicDataModel = value!;
//       countryCode.value = '234';
//       isoCode.value = 'NG';
//       _isLoading.value = false;
//       update();
//     }).catchError(
//       (onError) {
//         log.e(onError);
//       },
//     );
//     update();
//     return _basicDataModel;
//   }

//   Future<BasicDataModel> getBasicData() async {
//     update();

//     // calling  from api service
//     await ApiServices.basicData().then((value) {
//       _basicDataModel = value!;
//       countryCode.value =
//           _basicDataModel.data.countries.first.mobileCode.toString();
//       isoCode.value = _basicDataModel.data.countries.first.iso2.toString();
//       _isLoading.value = false;
//       update();
//     }).catchError(
//       (onError) {
//         log.e(onError);
//       },
//     );
//     update();
//     return _basicDataModel;
//   }

//   final _isInsertLoading = false.obs;

//   bool get isInsertLoading => _isInsertLoading.value;

//   late CommonSuccessModel _successDatya;

//   CommonSuccessModel get successDatya => _successDatya;

//   Future<CommonSuccessModel> topUpApiProcess({
//     required String type,
//     required String amount,
//     required String number,
//   }) async {
//     _isInsertLoading.value = true;
//     update();

//     Map<String, dynamic> inputBody = {
//       'topup_type': type,
//       'mobile_number': number,
//       'amount': amount,
//       'currency': selectMainWallet.value!.currency.code,
//       'mobile_code': countryCode.value,
//     };
//     // calling login api from api service
//     await ApiServices.topupConfirmedApi(body: inputBody).then((value) {
//       _successDatya = value!;
//       _isInsertLoading.value = false;
//       update();

//       // Get.offAllNamed(Routes.bottomNavBarScreen);
//     }).catchError((onError) {
//       log.e(onError);
//     });

//     _isInsertLoading.value = false;
//     update();
//     return _successDatya;
//   }

//   Future<CommonSuccessModel> ngnTopUpApiProcess() async {
//     _isInsertLoading.value = true;
//     update();

//     Map<String, dynamic> inputBody = {
//       'phone_number': '0${mobileNumberController.text}',
//       'amount': amountController.text,
//       'serviceCategoryId': serv.value,
//     };
//     // calling login api from api service
//     await SafehavenServices.ngnTopupConfirmedApi(body: inputBody).then((value) {
//       _successDatya = value!;
//       _isInsertLoading.value = false;
//       update();

//       // Get.offAllNamed(Routes.bottomNavBarScreen);
//     }).catchError((onError) {
//       log.e(onError);
//     });

//     _isInsertLoading.value = false;
//     update();
//     return _successDatya;
//   }

//   Future<CommonSuccessModel> mobileTopUpAutomaticProcess() async {
//     _isInsertLoading.value = true;
//     update();

//     Map<String, dynamic> inputBody = {
//       'operator_id': operatorId.value,
//       'mobile_code': countryCode.value,
//       'mobile_number': mobileNumberController.text,
//       'country_code': isoCode.value,
//       'amount': amountController.text,
//       'currency': selectMainWallet.value!.currency.code,
//     };

//     await ApiServices.topUpAutomaticConfirmedApi(body: inputBody).then((value) {
//       _successDatya = value!;
//       _isInsertLoading.value = false;
//       update();
//     }).catchError((onError) {
//       log.e(onError);
//     });

//     _isInsertLoading.value = false;
//     update();
//     return _successDatya;
//   }

//   String? getType(String value) {
//     for (var element in topUpInfoData.data.topupTypes) {
//       if (element.name == value) {
//         debugPrint(element.id.toString());
//         debugPrint(element.name);
//         debugPrint("Done");
//         return element.id.toString();
//       }
//     }
//     return null;
//   }

//   void gotoMobilePreview(BuildContext context) {
//     Get.toNamed(Routes.mobilePreviewScreen);
//   }

//   RxDouble getFee({required double rate}) {
//     double value = fixedCharge.value * rate;
//     value = value +
//         (double.parse(
//                 amountController.text.isEmpty ? '0.0' : amountController.text) *
//             (percentCharge.value / 100));

//     if (amountController.text.isEmpty) {
//       totalFee.value = 0.0;
//     } else {
//       totalFee.value = value;
//     }

//     debugPrint(totalFee.value.toStringAsPrecision(2));
//     return totalFee;
//   }

//   RxDouble getAutomaticFee({required double rate}) {
//     double value = fixedCharge.value * rate;
//     value = value +
//         (double.parse(
//                 amountController.text.isEmpty ? '0.0' : amountController.text) *
//             (operatorPercentCharge.value / 100));

//     if (amountController.text.isEmpty) {
//       operatorTotalFee.value = 0.0;
//     } else {
//       operatorTotalFee.value = value;
//     }

//     debugPrint(operatorTotalFee.value.toStringAsPrecision(2));
//     return operatorTotalFee;
//   }

//   final _isDetectLoading = false.obs;

//   bool get isDetectLoading => _isDetectLoading.value;

//   late DetectOperatorModel _detectOperatorModel;

//   DetectOperatorModel get detectOperatorModel => _detectOperatorModel;

//   // --------------------------- Api function ----------------------------------
//   // get bill pay data function
//   Future<DetectOperatorModel> getDetectOperator() async {
//     _isDetectLoading.value = true;
//     update();

//     await ApiServices.getDetectOperator(
//       mobileNumber: mobileNumberController.text,
//       countryCode: isoCode.value,
//       mobileCode: countryCode.value,
//     ).then((value) {
//       _detectOperatorModel = value!;
//       var data = _detectOperatorModel.data.data;

//       if (_detectOperatorModel.data.status == false) {
//         CustomSnackBar.error(_detectOperatorModel.data.message);
//         isGettingOperator.value = false;
//       } else {
//         operatorCurrency.value = data!.receiverCurrencyCode!;
//         operatorLimitMin.value = data.minAmount;
//         operatorLimitMax.value = data.maxAmount;
//         operatorLocalLimitMin.value = data.localMinAmount;
//         operatorLocalLimitMax.value = data.localMaxAmount;
//         operatorPercentCharge.value = data.fees!.internationalPercentage!;
//         operatorFixedCharge.value = data.fees!.international!;
//         operatorRate.value = data.receiverCurrencyRate!;
//         operatorId.value = data.operatorId.toString();
//         isGettingOperator.value = true;
//       }
//       _isDetectLoading.value = false;
//       update();
//     }).catchError((onError) {
//       log.e(onError);
//       isGettingOperator.value = false;
//       _isDetectLoading.value = false;
//     });

//     update();
//     return _detectOperatorModel;
//   }
// }






import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/model/categories/topup/ngn_topup_model.dart';
import 'package:qrpay/backend/services/safehaven/safehaven_servce.dart';
import 'package:qrpay/backend/utils/custom_snackbar.dart';
import 'package:qrpay/backend/utils/logger.dart';
import 'package:qrpay/routes/routes.dart';

import '../../../backend/model/auth/registation/basic_data_model.dart';
import '../../../backend/model/categories/topup/detect_operator_model.dart';
import '../../../backend/model/categories/topup/topup_info_model.dart';
import '../../../backend/model/common/common_success_model.dart';
import '../../../backend/model/wallets/wallets_model.dart';
import '../../../backend/services/api_services.dart';
import '../../wallets/wallets_controller.dart';

final log = logger(MobileTopupController);

class MobileTopupController extends GetxController {
  final walletsController = Get.find<WalletsController>();
  RxString billMethodselected = "".obs;
  RxString countryCode = ''.obs;
  RxString isoCode = ''.obs;
  RxInt selectedAmount = (-1).obs;

  RxString type = "".obs;
  // RxString selectTopUpType = "MANUAL".obs;
  RxString selectTopUpType = "AUTOMATIC".obs;
  List<String> billList = [];
  List<String> topUpTypeList = ['AUTOMATIC', 'MANUAL'];
  final mobileNumberController = TextEditingController();
  final amountController = TextEditingController();
  RxDouble fee = 0.0.obs;
  RxDouble limitMin = 0.0.obs;
  RxDouble limitMax = 0.0.obs;
  RxDouble percentCharge = 0.0.obs;
  RxDouble fixedCharge = 0.0.obs;
  RxDouble rate = 0.0.obs;
  RxDouble totalFee = 0.0.obs;
  RxString baseCurrency = "".obs;

  /// Automatic mobile top up
  RxDouble operatorLimitMin = 0.0.obs;
  RxDouble operatorLimitMax = 0.0.obs;
  RxDouble operatorLocalLimitMin = 0.0.obs;
  RxDouble operatorLocalLimitMax = 0.0.obs;
  RxDouble operatorPercentCharge = 0.0.obs;
  RxDouble operatorFixedCharge = 0.0.obs;
  RxDouble operatorFee = 0.0.obs;
  RxDouble operatorRate = 0.0.obs;
  RxDouble operatorTotalFee = 0.0.obs;
  RxString operatorCurrency = "".obs;
  RxString operatorId = "".obs;
  RxString serv = "".obs;
  RxDouble exchangeRate = 0.0.obs;
  RxString operatorSelected = "".obs;

  RxBool isGettingOperator = false.obs;
  Rxn<MainUserWallet> selectMainWallet = Rxn<MainUserWallet>();
  List<MainUserWallet> walletsList = [];
  @override
  void onInit() async {
    super.onInit();
    countryCode.value = '234';
  isoCode.value = 'NG';
  await getBasicData(); // or getNgnBasicData()
    // await getTopUpInfoData();
  }

  List<MainUserWallet>? get userWallets {
    return walletsController.walletsInfoModel.data?.userWallets;
  }

  final _isLoading = false.obs;

  bool get isLoading => _isLoading.value;

  late TopUpInfoModel _topUpInfoData;
  TopUpInfoModel get topUpInfoData => _topUpInfoData;

  TopupNgnInfoModel _topupNgnInfoModel = TopupNgnInfoModel();
  TopupNgnInfoModel get topupNgnInfoModel => _topupNgnInfoModel;

  // --------------------------- Api function ----------------------------------
  // get bill pay data function
  Future<TopUpInfoModel> getTopUpInfoData() async {
    _isLoading.value = true;
    update();

    await ApiServices.topupInfoApi().then((value) {
      _topUpInfoData = value!;
      getBasicData();

      // Get wallet information
      selectMainWallet.value =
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
      baseCurrency.value = _topUpInfoData.data.baseCurr;
      limitMin.value = _topUpInfoData.data.topupCharge.minLimit;
      limitMax.value = _topUpInfoData.data.topupCharge.maxLimit;
      percentCharge.value = _topUpInfoData.data.topupCharge.percentCharge;
      fixedCharge.value = _topUpInfoData.data.topupCharge.fixedCharge;
      rate.value = _topUpInfoData.data.baseCurrRate;

      billMethodselected.value = _topUpInfoData.data.topupTypes.first.name;
      for (var element in _topUpInfoData.data.topupTypes) {
        billList.add(element.name);
      }
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    // _isLoading.value = false;
    update();
    return _topUpInfoData;
  }

  Future<TopUpInfoModel> updateTopUpInfoData(
      {required MainUserWallet mainUserWallet}) async {
    _isLoading.value = true;
    update();

    await ApiServices.topupInfoApi(mainUserWallet: mainUserWallet)
        .then((value) async {
      _topUpInfoData = value!;
      await getBasicData();

      // Get wallet information
      selectMainWallet.value =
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
      baseCurrency.value = _topUpInfoData.data.baseCurr;
      limitMin.value = _topUpInfoData.data.topupCharge.minLimit;
      limitMax.value = _topUpInfoData.data.topupCharge.maxLimit;
      percentCharge.value = _topUpInfoData.data.topupCharge.percentCharge;
      fixedCharge.value = _topUpInfoData.data.topupCharge.fixedCharge;
      rate.value = _topUpInfoData.data.baseCurrRate;

      billMethodselected.value = _topUpInfoData.data.topupTypes.first.name;
      for (var element in _topUpInfoData.data.topupTypes) {
        billList.add(element.name);
      }
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    // _isLoading.value = false;
    update();
    return _topUpInfoData;
  }

// final billTypes = topupNgnInfoModel.data?.billType ?? {};

// // To get operator names:
// final operatorNames = billTypes.keys.toList();

// // To access a specific operator:
// final mtnOperator = billTypes['mtn'];
//   Future<TopupNgnInfoModel> updateNgnTopUpInfoData() async {
//     _isLoading.value = true;
//     update();

//     await SafehavenServices.ngnTopupInfoApi().then((value) async {
//       _topupNgnInfoModel = value!;
//       await getNgnBasicData();

//       // Get wallet information
//       selectMainWallet.value =
//           walletsController.walletsInfoModel.data?.userWallets.first;
//       for (var element
//           in walletsController.walletsInfoModel.data!.userWallets) {
//         walletsList.add(
//           MainUserWallet(
//             balance: element.balance,
//             currency: element.currency,
//             status: element.status,
//           ),
//         );
//       }
//       baseCurrency.value = _topUpInfoData.data.baseCurr;
//       limitMin.value = _topUpInfoData.data.topupCharge.minLimit;
//       limitMax.value = _topUpInfoData.data.topupCharge.maxLimit;
//       percentCharge.value = _topUpInfoData.data.topupCharge.percentCharge;
//       fixedCharge.value = _topUpInfoData.data.topupCharge.fixedCharge;
//       rate.value = _topUpInfoData.data.baseCurrRate;

//       billMethodselected.value = _topUpInfoData.data.topupTypes.first.name;
//       for (var element in _topUpInfoData.data.topupTypes) {
//         billList.add(element.name);
//       }
//       update();
//     }).catchError((onError) {
//       log.e(onError);
//     });

//     // _isLoading.value = false;
//     update();
//     return _topupNgnInfoModel;
//   }





RxMap<String, dynamic> billTypes = <String, dynamic>{}.obs;
  RxList<String> operatorNames = <String>[].obs;
  RxString selectedOperatorKey = ''.obs;

  // Update your updateNgnTopUpInfoData method
  Future<TopupNgnInfoModel> updateNgnTopUpInfoData() async {
    _isLoading.value = true;
    update();

    await SafehavenServices.ngnTopupInfoApi().then((value) async {
      _topupNgnInfoModel = value!;
        billTypes.value = _topupNgnInfoModel.data?.billType ?? {};
      operatorNames.value = billTypes.keys.toList();

      // Set default operator if available
      if (operatorNames.isNotEmpty) {
        selectedOperatorKey.value = operatorNames.first;
        serv.value = operatorNames.first; // Or map to serviceCategoryId
      }

  

      // ... rest of your existing code ...
    }).catchError((onError) {
      log.e(onError);
    });

    _isLoading.value = false;
    update();
    return _topupNgnInfoModel;
  }

  // Add this helper method to get the current selected operator name
  String get selectedOperatorName {
    return billTypes[selectedOperatorKey.value] ?? '';
  }
  late BasicDataModel _basicDataModel;

  BasicDataModel get basicDataModel => _basicDataModel;

  Future<BasicDataModel> getNgnBasicData() async {
    update();

    // calling  from api service
    await ApiServices.basicData().then((value) {
      _basicDataModel = value!;
      countryCode.value = '234';
      isoCode.value = 'NG';
      _isLoading.value = false;
      update();
    }).catchError(
      (onError) {
        log.e(onError);
      },
    );
    update();
    return _basicDataModel;
  }

  Future<BasicDataModel> getBasicData() async {
    update();

    // calling  from api service
    await ApiServices.basicData().then((value) {
      _basicDataModel = value!;
      countryCode.value =
          _basicDataModel.data.countries.first.mobileCode.toString();
      isoCode.value = _basicDataModel.data.countries.first.iso2.toString();
      _isLoading.value = false;
      update();
    }).catchError(
      (onError) {
        log.e(onError);
      },
    );
    update();
    return _basicDataModel;
  }

  final _isInsertLoading = false.obs;

  bool get isInsertLoading => _isInsertLoading.value;

  late CommonSuccessModel _successDatya;

  CommonSuccessModel get successDatya => _successDatya;

  Future<CommonSuccessModel> topUpApiProcess({
    required String type,
    required String amount,
    required String number,
  }) async {
    _isInsertLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      'topup_type': type,
      'mobile_number': number,
      'amount': amount,
      'currency': selectMainWallet.value!.currency.code,
      'mobile_code': countryCode.value,
    };
    // calling login api from api service
    await ApiServices.topupConfirmedApi(body: inputBody).then((value) {
      _successDatya = value!;
      _isInsertLoading.value = false;
      update();

      // Get.offAllNamed(Routes.bottomNavBarScreen);
    }).catchError((onError) {
      log.e(onError);
    });

    _isInsertLoading.value = false;
    update();
    return _successDatya;
  }

  Future<CommonSuccessModel> ngnTopUpApiProcess() async {
    _isInsertLoading.value = true;
    update();
    if (serv.value.isEmpty) {
      CustomSnackBar.error('Please select an operator first');
      _isInsertLoading.value = false;
      update();
    }
    
    Map<String, dynamic> inputBody = {
      'phone_number': '0${mobileNumberController.text}',
      'amount': amountController.text,
      'serviceCategoryId': serv.value,
    };
    // calling login api from api service
    await SafehavenServices.ngnTopupConfirmedApi(body: inputBody).then((value) {
      _successDatya = value!;
      _isInsertLoading.value = false;
      update();

      // Get.offAllNamed(Routes.bottomNavBarScreen);
    }).catchError((onError) {
      log.e(onError);
    });

    _isInsertLoading.value = false;
    update();
    return _successDatya;
  }

  Future<CommonSuccessModel> mobileTopUpAutomaticProcess() async {
    _isInsertLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      'operator_id': operatorId.value,
      'mobile_code': countryCode.value,
      'mobile_number': mobileNumberController.text,
      'country_code': isoCode.value,
      'amount': amountController.text,
      'currency': selectMainWallet.value!.currency.code,
    };

    await ApiServices.topUpAutomaticConfirmedApi(body: inputBody).then((value) {
      _successDatya = value!;
      _isInsertLoading.value = false;
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    _isInsertLoading.value = false;
    update();
    return _successDatya;
  }

  String? getType(String value) {
    for (var element in topUpInfoData.data.topupTypes) {
      if (element.name == value) {
        debugPrint(element.id.toString());
        debugPrint(element.name);
        debugPrint("Done");
        return element.id.toString();
      }
    }
    return null;
  }

  void gotoMobilePreview(BuildContext context) {
    Get.toNamed(Routes.mobilePreviewScreen);
  }

  RxDouble getFee({required double rate}) {
    double value = fixedCharge.value * rate;
    value = value +
        (double.parse(
                amountController.text.isEmpty ? '0.0' : amountController.text) *
            (percentCharge.value / 100));

    if (amountController.text.isEmpty) {
      totalFee.value = 0.0;
    } else {
      totalFee.value = value;
    }

    debugPrint(totalFee.value.toStringAsPrecision(2));
    return totalFee;
  }

  RxDouble getAutomaticFee({required double rate}) {
    double value = fixedCharge.value * rate;
    value = value +
        (double.parse(
                amountController.text.isEmpty ? '0.0' : amountController.text) *
            (operatorPercentCharge.value / 100));

    if (amountController.text.isEmpty) {
      operatorTotalFee.value = 0.0;
    } else {
      operatorTotalFee.value = value;
    }

    debugPrint(operatorTotalFee.value.toStringAsPrecision(2));
    return operatorTotalFee;
  }

  final _isDetectLoading = false.obs;

  bool get isDetectLoading => _isDetectLoading.value;

  late DetectOperatorModel _detectOperatorModel;

  DetectOperatorModel get detectOperatorModel => _detectOperatorModel;

  // --------------------------- Api function ----------------------------------
  // get bill pay data function
  Future<DetectOperatorModel> getDetectOperator() async {
    _isDetectLoading.value = true;
    update();
    // Ensure we have valid values before making the request
    if (countryCode.value.isEmpty || isoCode.value.isEmpty) {
      await getBasicData(); // or getNgnBasicData() depending on your flow
    }
    await ApiServices.getDetectOperator(
      mobileNumber: mobileNumberController.text,
      countryCode: isoCode.value,
      mobileCode: countryCode.value,
    ).then((value) {
      _detectOperatorModel = value!;
      var data = _detectOperatorModel.data.data;

      if (_detectOperatorModel.data.status == false) {
        CustomSnackBar.error(_detectOperatorModel.data.message);
        isGettingOperator.value = false;
      } else {
        operatorCurrency.value = data!.receiverCurrencyCode!;
        operatorLimitMin.value = data.minAmount;
        operatorLimitMax.value = data.maxAmount;
        operatorLocalLimitMin.value = data.localMinAmount;
        operatorLocalLimitMax.value = data.localMaxAmount;
        operatorPercentCharge.value = data.fees!.internationalPercentage!;
        operatorFixedCharge.value = data.fees!.international!;
        operatorRate.value = data.receiverCurrencyRate!;
        operatorId.value = data.operatorId.toString();
        isGettingOperator.value = true;
      }
      _isDetectLoading.value = false;
      update();
    }).catchError((onError) {
      log.e(onError);
      isGettingOperator.value = false;
      _isDetectLoading.value = false;
    });

    update();
    return _detectOperatorModel;
  }
}
