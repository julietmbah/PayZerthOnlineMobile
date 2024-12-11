import 'package:qrpay/holypay/holypay_dashboard.dart';
import 'package:get/get.dart';
import 'package:qrpay/paycom/paycom_dashboard.dart';

class PCNavbarController extends GetxController {
  final RxInt selectedIndex = 0.obs;
  final List page = [PaycomDashboard(),PaycomDashboard(), PaycomDashboard(), PaycomDashboard()];

  void selectedPage(int index) {
    selectedIndex.value = index;
  }
}
