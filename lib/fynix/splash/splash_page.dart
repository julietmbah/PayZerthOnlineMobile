import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/controller/app_settings/app_settings_controller.dart';
import 'package:qrpay/language/language_controller.dart';

import '../../routes/routes.dart';


class FynxSplashPage extends StatefulWidget {
  const FynxSplashPage({super.key});

  @override
  State<FynxSplashPage> createState() => _FynxSplashPageState();
}

class _FynxSplashPageState extends State<FynxSplashPage> {
  final controller = Get.find<AppSettingsController>();
  final languageController = Get.find<LanguageController>();
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2000), () {
      Get.offAllNamed(Routes.fynxOnboard); // Lead to Fynix Onboarding
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(child: Image.asset('assets/images/app_logo_image.png'),),
      ),
    );
  }
}
