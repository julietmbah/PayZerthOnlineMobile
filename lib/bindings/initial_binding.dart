import 'package:get/get.dart';

import '../controller/navbar/dashboard_controller.dart';
import '../controller/wallets/wallets_controller.dart';
import '../holypay/controller/dashboard_controller.dart';
import '../paycom/controller/paycomdashboard_controller.dart';

class InitialScreenBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(DashBoardController());
    Get.put(WalletsController());
    Get.lazyPut(()=>HolyPayDashboardController());
    Get.lazyPut(()=>PayComDashboardController());
  }
}
