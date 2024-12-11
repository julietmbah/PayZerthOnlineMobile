import 'package:qrpay/agentlib/views/profile/profile_screen.dart';
import 'package:qrpay/holypay/holypay_dashboard.dart';
import 'package:get/get.dart';
import '../../views/drawer/transaction_logs_screen.dart';
import 'package:qrpay/views/navbar/notification_screen.dart';
import '../../widgets/drawer/drawer_widget.dart';

class HPNavbarController extends GetxController {
  final RxInt selectedIndex = 0.obs;
  final List page = [HolypayDashboard(),TransactionLogScreen(),NotificationScreen(),CustomDrawer(),];

  void selectedPage(int index) {
    selectedIndex.value = index;
  }
}
