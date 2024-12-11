import 'package:qrpay/holypay/holypay_dashboard.dart';
import 'package:get/get.dart';

class HPNavbarController extends GetxController {
  final RxInt selectedIndex = 0.obs;
  final List page = [HolypayDashboard(),HolypayDashboard(),HolypayDashboard(),HolypayDashboard()];

  void selectedPage(int index) {
    selectedIndex.value = index;
  }
}
