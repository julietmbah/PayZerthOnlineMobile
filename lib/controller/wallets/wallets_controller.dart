import 'package:get/get.dart';

import '../../backend/model/wallets/wallets_model.dart';
import '../../backend/services/api_services.dart';

class WalletsController extends GetxController {
  RxDouble exchangeRate = 0.0.obs;

  @override
  void onInit() {
    getWalletsInfoProcess();
    super.onInit();
  }

  final _isLoading = false.obs;
  bool get isLoading => _isLoading.value;
  WalletsModel _walletsInfoModel = WalletsModel();
  WalletsModel get walletsInfoModel => _walletsInfoModel;
  Future<WalletsModel> getWalletsInfoProcess() async {
    _isLoading.value = true;
    update();

    try {
      final value = await ApiServices.walletsInfoApi();

      _walletsInfoModel = value!;
      double currencyRate =
          _walletsInfoModel.data?.userWallets.first.currency.rate;
      exchangeRate.value = (currencyRate * currencyRate);
      update();
      _isLoading.value = false;
      update();
    } catch (onError) {
      log.e(onError);
      _isLoading.value = false;
    }

    // ApiServices.walletsInfoApi().then((value) {
    //   log.e("wallet here: ${value?.data}");
    //   _walletsInfoModel = value!;
    //   double currencyRate = _walletsInfoModel.data.userWallets.first.currency.rate;
    //   exchangeRate.value = (currencyRate * currencyRate);
    //   update();
    //   _isLoading.value = false;
    //   update();
    // }).catchError((onError) {
    //   log.e(onError);
    //   _isLoading.value = false;
    // });

    _isLoading.value = false;
    update();
    return _walletsInfoModel;
  }
}
