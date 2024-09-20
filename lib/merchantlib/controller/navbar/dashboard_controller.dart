import 'package:get/get.dart';

import '../../backend/model/bottom_navbar_model/dashboard_model.dart';
import '../../backend/services/api_services.dart';

class DashBoardController extends GetxController {
  RxBool receiveMoney = false.obs;
  RxBool withdrawMoney = false.obs;
  RxBool developerApiKey = false.obs;
  RxBool gatewaySetting = false.obs;
  RxBool payLink = false.obs;
  @override
  void onInit() {
    getDashboardData();
    super.onInit();
  }

  final _isLoading = false.obs;

  bool get isLoading => _isLoading.value;
  late DashboardModel _dashboardModel;

  DashboardModel get dashBoardModel => _dashboardModel;

  Future<DashboardModel> getDashboardData() async {
    _isLoading.value = true;
    update();

    // calling  from api service
    await ApiServices.dashboardApi().then((value) {
      _dashboardModel = value!;
      var moduleAccess = _dashboardModel.data.moduleAccess;
      receiveMoney.value = moduleAccess.receiveMoney;
      withdrawMoney.value = moduleAccess.withdrawMoney;
      developerApiKey.value = moduleAccess.developerApiKey;
      gatewaySetting.value = moduleAccess.gatewaySetting;
      payLink.value = moduleAccess.payLink;
      _isLoading.value = false;
      update();
    }).catchError((onError) {
      log.e(onError);
    });
    update();
    return _dashboardModel;
  }
}
