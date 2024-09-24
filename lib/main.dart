import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';
import 'package:get/get.dart';
import 'package:qrpay/agentlib/my_agent_app.dart';
import 'package:qrpay/app_controller.dart';
import 'package:qrpay/merchantlib/my_merchant_app.dart';
import 'package:qrpay/my_app.dart';
import 'package:qrpay/backend/services/notification_service.dart';
import 'package:qrpay/backend/utils/network_check/dependency_injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();

  // Locking Device Orientation
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  NotificationService.init();
  // check internet connection
  InternetCheckDependencyInjection.init();

  // Initialize GetStorage for state persistence
  await GetStorage.init();

  // Run the selected app
  runApp(const AppSwitcher());
}

// AppSwitcher observes appType and rebuilds when it changes
class AppSwitcher extends StatelessWidget {
  const AppSwitcher({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetX<AppController>(
      init: AppController(),
      builder: (controller) {
        switch (controller.appType.value) {
          case AppType.MyAgentApp:
            return const MyAgentApp();
          case AppType.MyMerchantApp:
            return const MyMerchantApp();
          case AppType.MyApp:
          default:
            return const MyApp();
        }
      },
    );
  }
}

