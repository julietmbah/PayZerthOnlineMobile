import 'package:intl/intl.dart';

import '../../../../../backend/services/api_services.dart';
import '../../../../backend/local_storage/local_storage.dart';
import '../../../../backend/model/categories/virtual_card/strowallet_models/strowallet_card_model.dart';
import '../../../../backend/model/common/common_success_model.dart';
import '../../../../backend/model/wallets/wallets_model.dart';

import '../../../../backend/services/strowallet_api_services.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/others/congratulation_widget.dart';
import '../../../navbar/dashboard_controller.dart';
import '../../../wallets/wallets_controller.dart';





class VirtualStrowalletCardController extends GetxController {
  final dashboardController = Get.find<DashBoardController>();
  final fundAmountController = TextEditingController();

  final firstNameController = TextEditingController();
  final passportController = TextEditingController();
  final lastNameController = TextEditingController();
  final houseNumberController = TextEditingController();
  final cardHolderNameController = TextEditingController();
  final idNumberController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final dateOfBirthController = TextEditingController();
  final lineController = TextEditingController();
  final stateController = TextEditingController();
  final zipcodeController = TextEditingController();
  final cityController = TextEditingController();
  final countryController = TextEditingController();
  final idTypeController = TextEditingController();
  final walletsController = Get.find<WalletsController>();

  RxString strowalletCardId = "".obs;
  RxInt activeIndicatorIndex = 0.obs;
  RxDouble limitMin = 0.00.obs;
  RxDouble limitMax = 0.00.obs;
  RxDouble totalCharge = 0.00.obs;
  RxDouble totalPay = 0.00.obs;
  RxDouble percentCharge = 0.00.obs;
  // RxDouble amount = 0.00.obs;

  List<SupportedCurrency> supportedCurrencyList = [];
  Rxn<SupportedCurrency> selectedSupportedCurrency = Rxn<SupportedCurrency>();
  Rxn<MainUserWallet> selectMainWallet = Rxn<MainUserWallet>();
  List<MainUserWallet> walletsList = [];

  @override
  void onInit() async {
    super.onInit();
    if (LocalStorages.getCardType() == 'strowallet') {
      await getStrowalletCardData();
    }
  }

  changeIndicator(int value) {
    activeIndicatorIndex.value = value;
  }

  final _isLoading = false.obs;
  bool get isLoading => _isLoading.value;

  late StrowalletCardModel _strowalletCardModel;
  StrowalletCardModel get strowalletCardModel => _strowalletCardModel;

  Future<StrowalletCardModel> getStrowalletCardData() async {
    _isLoading.value = true;
    update();

    try {
      final value = await StrowalletApiServices.strowalletCardInfoApi();
      // log.e("here ${value?.message.success}");
      _strowalletCardModel = value!;

      if (_strowalletCardModel.data.myCards.isNotEmpty) {
        strowalletCardId.value = _strowalletCardModel.data.myCards.first.cardId;
      }
      limitMin.value = _strowalletCardModel.data.cardCharge.minLimit;
      limitMax.value = _strowalletCardModel.data.cardCharge.maxLimit;
      selectedSupportedCurrency.value =
          _strowalletCardModel.data.supportedCurrency.first;
      for (var v in _strowalletCardModel.data.supportedCurrency) {
        supportedCurrencyList.add(
          SupportedCurrency(
            id: v.id,
            country: v.country,
            name: v.name,
            code: v.code,
            type: v.type,
            rate: v.rate,
            supportedCurrencyDefault: v.supportedCurrencyDefault,
            status: v.status,
            createdAt: v.createdAt,
            currencyImage: v.currencyImage,
          ),
        );
      }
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
      _calculation();
      update();
    } catch (onError) {
      log.e(onError);
    }

    _isLoading.value = false;
    update();
    return _strowalletCardModel;
  }

  //>> with out loading
  Future<StrowalletCardModel> getStrowalletCardInfo() async {
    update();

    await StrowalletApiServices.strowalletCardInfoApi().then((value) {
      _strowalletCardModel = value!;

      if (_strowalletCardModel.data.myCards.isNotEmpty) {
        strowalletCardId.value = _strowalletCardModel.data.myCards.first.cardId;
      }
      _calculation();
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    update();
    return _strowalletCardModel;
  }

  ///  >>>>>> Start buyCard process
  final _isBuyCardLoading = false.obs;
  bool get isBuyCardLoading => _isBuyCardLoading.value;
  late CommonSuccessModel _buyCardModel;
  CommonSuccessModel get buyCardModel => _buyCardModel;

  Future<CommonSuccessModel> buyCardProcess(context) async {
    _isBuyCardLoading.value = true;
    update();
    Map<String, dynamic> inputBody = {
      "card_amount": fundAmountController.text,
      "first_name": firstNameController.text,
      "last_name": lastNameController.text,
      "house_number": houseNumberController.text,
      "customer_email": emailController.text,
      "phone": emailController.text,
      "date_of_birth": dateOfBirthController.text,
      "line1": lineController.text,
      "passport_number": passportController.text,
      "zip_code": zipcodeController.text,
      "name_on_card": cardHolderNameController.text,
    };
    await StrowalletApiServices.strowalletBuyCardApi(body: inputBody)
        .then((value) {
      _buyCardModel = value!;
      StatusScreen.show(
        context: context,
        subTitle: Strings.yourCardSuccess.tr,
        onPressed: () {
          Get.offAllNamed(Routes.bottomNavBarScreen);
        },
      );
      update();
    }).catchError((onError) {
      log.e(onError);
      update();
    });
    _isBuyCardLoading.value = false;
    update();
    return _buyCardModel;
  }

  void _calculation() {
    CardCharge data = _strowalletCardModel.data.cardCharge;
    double amount = 0.0;

    if (fundAmountController.text.isNotEmpty) {
      try {
        amount = double.parse(fundAmountController.text);
      } catch (e) {
        // print('Error parsing double: $e');
      }
    }

    percentCharge.value = ((amount / 100) * data.percentCharge);
    totalCharge.value =
        double.parse(data.fixedCharge.toString()) + percentCharge.value;
    totalPay.value = amount + totalCharge.value;
  }

  String getDay(String value) {
    DateTime startDate = DateTime.parse(value);
    var date = DateFormat('dd').format(startDate);
    return date.toString();
  }

  String getMonth(String value) {
    DateTime startDate = DateTime.parse(value);
    var date = DateFormat('MMMM').format(startDate);
    return date.toString();
  }

  // flutterwave make card default options
  final _isMakeDefaultLoading = false.obs;

  bool get isMakeDefaultLoading => _isMakeDefaultLoading.value;

  late CommonSuccessModel _cardDefaultModel;

  CommonSuccessModel get cardDefaultModel => _cardDefaultModel;

  // ------------------------------API Function---------------------------------
  //
  Future<CommonSuccessModel> makeCardDefaultProcess(String cardId) async {
    _isMakeDefaultLoading.value = true;
    Map<String, dynamic> inputBody = {'card_id': cardId};

    update();

    await StrowalletApiServices.strowalletCardMakeOrRemoveDefaultApi(
            body: inputBody)
        .then((value) async {
      _cardDefaultModel = value!;
      await getStrowalletCardData();
      update();
    }).catchError((onError) {
      log.e(onError);
    });

    _isMakeDefaultLoading.value = false;
    update();
    return _cardDefaultModel;
  }

  void calculation() {
    CardCharge data = _strowalletCardModel.data.cardCharge;
    double amount = 0.0;

    if (fundAmountController.text.isNotEmpty) {
      try {
        amount = double.parse(fundAmountController.text);
      } catch (e) {
        // print('Error parsing double: $e');
      }
    }

    percentCharge.value = ((amount / 100) * data.percentCharge);
    totalCharge.value = (double.parse(data.fixedCharge.toString()) *
            selectedSupportedCurrency.value!.rate) +
        percentCharge.value;

    totalPay.value = amount + totalCharge.value;
  }

  updateLimit() {
    var limit = _strowalletCardModel.data.cardCharge;
    limitMax.value = limit.maxLimit * selectMainWallet.value!.currency.rate;
    limitMin.value = limit.minLimit * selectMainWallet.value!.currency.rate;
  }
}
