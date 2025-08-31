import 'package:carousel_slider/carousel_slider.dart';
import 'package:pusher_beams/pusher_beams.dart';
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/backend/model/pusher/pusher_beams_model.dart';
import 'package:qrpay/backend/services/api_endpoint.dart';
import 'package:qrpay/backend/services/pusher/pusher_api_services.dart';
import 'package:qrpay/utils/basic_screen_imports.dart' as customer;
import 'package:qrpay/views/categories/cryptoCustody/crypto_currency/views/cryptohomescreen.dart';

import '../../backend/model/bottom_navbar_model/dashboard_model.dart';
import '../../backend/services/api_services.dart';
import '../../custom_assets/assets.gen.dart';
import '../../model/categories_model.dart';
import '../../routes/routes.dart';
import '../wallets/wallets_controller.dart';

class DashBoardController extends customer.GetxController {
  List<CategoriesModel> categoriesData = [];
  final CarouselSliderController carouselController = CarouselSliderController();
  final walletController = customer.Get.put(WalletsController());
  customer.RxInt current = 0.obs;
  customer.RxInt switchCurrency = 0.obs;

  customer.RxDouble percentCharge = 0.0.obs;
  customer.RxDouble fixedCharge = 0.0.obs;
  customer.RxDouble rate = 0.0.obs;
  customer.RxDouble limitMin = 0.0.obs;
  customer.RxDouble limitMax = 0.0.obs;
  bool obscure = true;

  void setObscure() {
    obscure = !obscure;
    update();
  }

  customer.RxBool isFirst = true.obs;
  customer.RxBool isLoggedIn = true.obs;
  customer.RxBool showTutorial = false.obs;
  
  void checkAndShowTutorial() {
    if (!LocalStorages.isTutorialShown()) {
      showTutorial.value = true;
    }
  }
  
  void completeTutorial() {
    LocalStorages.saveTutorialShown();
    showTutorial.value = false;
  }
  Stream<DashboardModel> getDashboardDataStream() async* {
    //  while (isLoggedIn.value) {
    //   await Future.delayed(Duration(seconds: isFirst.value ? 0 : 1000));
    if (isLoggedIn.value) {
      DashboardModel data = await getDashboardData();
      await walletController.getWalletsInfoProcess();
      isFirst.value = false;
      yield data;
    }
    // }
  }

  final _isLoading = false.obs;
  bool get isLoading => _isLoading.value;
  late DashboardModel _dashboardModel;

  DashboardModel get dashBoardModel => _dashboardModel;

  Future<DashboardModel> getDashboardData() async {
    _isLoading.value = true;

    update();
    // calling  from api service
    await ApiServices.dashboardApi().then((value) async {
      if (value == null) {
        // Handle null response - likely due to expired token
        print('Dashboard API returned null - possible token expiration');
        if (!LocalStorages.isLoggedIn()) {
          // User was logged out due to expired token
          customer.Get.offAllNamed(Routes.signInScreen);
          return;
        }
        throw Exception('Failed to load dashboard data');
      }
      _dashboardModel = value;
      final data = _dashboardModel.data.moduleAccess;
      if (LocalStorages.isPusherAuthentication() == false) {
        await PusherBeams.instance.start(
          _dashboardModel.data.pusherCredentials.instanceId,
        );
        LocalStorages.savePusherInstanceId(
          key: _dashboardModel.data.pusherCredentials.instanceId,
        );
        getPusherAuth();
      }

      LocalStorages.saveCardType(
        cardName: _dashboardModel.data.activeVirtualSystem ?? '',
      );

      categoriesData.clear();

      if (data.sendMoney) {
        categoriesData.add(CategoriesModel(Assets.icon.send, customer.Strings.send, () {
          customer.Get.toNamed(Routes.moneyTransferScreen);
        }));
      }

      if (data.receiveMoney) {
        categoriesData
            .add(CategoriesModel(Assets.icon.receive, customer.Strings.receive, () {
          customer.Get.toNamed(Routes.moneyReceiveScreen);
        }));
      }

      if (data.remittanceMoney) {
        categoriesData.add(
            CategoriesModel(Assets.icon.remittance, customer.Strings.remittance, () {
              customer.Get.toNamed(Routes.remittanceScreen);
        }));
      }

      if (data.addMoney) {
        categoriesData.add(
          CategoriesModel(Assets.icon.deposit, customer.Strings.addMoney, () {
            customer.Get.toNamed(Routes.addMoneyScreen);
          }),
        );
      }

      if (data.withdrawMoney) {
        categoriesData.add(
          CategoriesModel(Assets.icon.withdraw, "Crypto Custody", () {
            customer.Get.to(() => const HomescreenCrypt ());
          }),
        );
      }

      if (data.makePayment) {
        categoriesData.add(
          CategoriesModel(Assets.icon.receipt, customer.Strings.makePayment, () {
            customer.Get.toNamed(Routes.makePaymentScreen);
          }),
        );
      }

      if (data.virtualCard) {
        categoriesData.add(
          CategoriesModel(
            Assets.icon.virtualCard,
            customer.Strings.virtualCard,
            () {
              customer.Get.toNamed(Routes.virtualCardScreen);
            },
          ),
        );
      }

      if (data.billPay) {
        categoriesData
            .add(CategoriesModel(Assets.icon.billPay, customer.Strings.billPay, () {
          customer.Get.toNamed(Routes.billPayScreen);
        }));
      }

      // if (data.mobileTopUp) {
      //   categoriesData.add(
      //     CategoriesModel(Assets.icon.mobileTopUp, customer.Strings.mobileTopUp, () {
      //       customer.Get.toNamed(Routes.mobileToUpScreen);
      //     }),
      //   );
      // }
      if (data.payLink) {
        categoriesData.add(
          CategoriesModel(Assets.icon.paylink, customer.Strings.payLink, () {
            customer.Get.toNamed(Routes.paymentLogScreen);
          }),
        );
      }

      if (data.requestMoney) {
        categoriesData.add(
          CategoriesModel(Assets.icon.requestMoney2, customer.Strings.requestMoney, () {
            customer.Get.toNamed(Routes.requestMoneyScreen);
          }),
        );
      }
if (data.cryptoCustody) {
        categoriesData.add(
          CategoriesModel(Assets.icon.exchangeAlt, customer.Strings.cryptoCustody, () {
            customer.Get.toNamed(Routes.homeCrypto);
          }),
        );
      }
      if (data.requestMoney) {
        categoriesData.add(
          CategoriesModel(Assets.icon.agent, customer.Strings.agentMoneyOut, () {
            customer.Get.toNamed(Routes.agentMoneyOutScreen);
          }),
        );
      }

      categoriesData.add(
        CategoriesModel(Assets.icon.exchangeAlt, customer.Strings.moneyExchange, () {
          customer.Get.toNamed(Routes.moneyExchange);
        }),
      );
      _isLoading.value = false;
      limitMin.value = _dashboardModel.data.cardReloadCharge.minLimit;
      limitMax.value = _dashboardModel.data.cardReloadCharge.maxLimit;
      percentCharge.value = _dashboardModel.data.cardReloadCharge.percentCharge;
      fixedCharge.value = _dashboardModel.data.cardReloadCharge.fixedCharge;
      _isLoading.value = false;
      update();
    }).catchError((onError) {
      log.e(onError);
    });
    update();
    return _dashboardModel;
  }

  // Register Pusher Beams
  final _isPusherBeamsLoading = false.obs;
  bool get isPusherBeamsLoading => _isPusherBeamsLoading.value;
  late PusherBeamsModel _pusherBeamsModel;

  PusherBeamsModel get pusherBeamsModel => _pusherBeamsModel;

  Future<PusherBeamsModel> getPusherAuth() async {
    _isPusherBeamsLoading.value = true;

    update();
    await PusherApiServices.getPusherBeamsAuth(LocalStorages.getId()!)
        .then((value) {
      _pusherBeamsModel = value!;
      getSecure();
      LocalStorages.savePusherAuthenticationKey(pusherAuthenticationKey: true);
      _isPusherBeamsLoading.value = false;
      update();
    }).catchError((onError) {
      log.e(onError);
    });
    update();
    return _pusherBeamsModel;
  }

  getSecure() async {
    final BeamsAuthProvider provider = BeamsAuthProvider()
      ..authUrl = ApiEndpoint.pusherBeamsAuthMain
      ..headers = {'Content-Type': 'application/json'}
      ..queryParams = {'user_id': '1'}
      ..credentials = 'omit';

    await PusherBeams.instance.setUserId(
      '1',
      provider,
      (error) => {
        if (error != null) {customer.debugPrint("----------$error---------")}
      },
    );
  }
}
