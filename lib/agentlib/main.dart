// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';
import 'package:qrpay/agentlib/my_agent_app.dart';
import 'package:qrpay/agentlib/backend/services/notification_service.dart';
import 'package:qrpay/agentlib/backend/utils/network_check/dependency_injection.dart';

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
  GetStorage.init();
  // main app
  runApp(const MyAgentApp());
}
