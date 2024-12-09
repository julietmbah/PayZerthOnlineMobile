import 'package:get/get.dart';

import 'package:qrpay/agentlib/controller/navbar/dashboard_controller.dart';
import 'package:qrpay/agentlib/controller/wallet/wallets_controller.dart';

class InitialScreenBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(DashBoardController());
    Get.put(WalletsController());
  }
}
