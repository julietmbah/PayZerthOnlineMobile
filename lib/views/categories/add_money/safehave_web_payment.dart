// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';

import '../../../merchantlib/backend/utils/custom_loading_api.dart';
import '../../../controller/categories/deposit/deposti_controller.dart';
import '../../../language/english.dart';
import '../../../routes/routes.dart';
import '../../../widgets/appbar/appbar_widget.dart';
import '../../../widgets/others/congratulation_widget.dart';

class SafeHavenWebPaymentScreen extends StatelessWidget {
  SafeHavenWebPaymentScreen({super.key});

  final controller = Get.put(DepositController());

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvoked: (value) {
        Get.offAllNamed(Routes.bottomNavBarScreen);
        // Get.offAllNamed(Routes.bottomNavBarScreen);
      },
      child: Scaffold(
        appBar: AppBarWidget(
          homeButtonShow: false,
          text: 'Safe Haven Payment',
          onTapLeading: () {
            Get.offAllNamed(Routes.bottomNavBarScreen);
            // Get.offAllNamed(Routes.bottomNavBarScreen);
          },
        ),
        body: Obx(
          () => controller.isLoading
              ? const CustomLoadingAPI()
              : _bodyWidget(context),
        ),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    final data = controller.addMoneyInsertSafeHavenModel;
    var paymentUrl = data.url;

    return InAppWebView(
      // initialUrlRequest: URLRequest(url: Uri.parse(paymentUrl)),
      initialUrlRequest: URLRequest(url: WebUri(paymentUrl!)),
      onWebViewCreated: (InAppWebViewController controller) {},
      onProgressChanged: (InAppWebViewController controller, int progress) {},
      onLoadStop: (controller, url) {
        print(":::::::::::::$url");
        if (url.toString().contains('/login')) {
          StatusScreen.show(
            context: context,
            subTitle: Strings.yourMoneyAddedSucces.tr,
            onPressed: () {
              Get.offAllNamed(Routes.bottomNavBarScreen);
              // Get.offAllNamed(Routes.bottomNavBarScreen);
            },
          );
        }
      },
    );
  }
}
