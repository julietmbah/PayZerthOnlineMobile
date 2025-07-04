import 'package:carousel_slider/carousel_controller.dart' as agent;
import 'package:get/get.dart';

import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';
import 'package:qrpay/agentlib/routes/routes.dart';

import 'package:qrpay/agentlib/utils/basic_screen_imports.dart' as agent;


class BuyGiftCardController extends GetxController {
  void ontapCard() {
    Get.toNamed(Routes.cardDetailsScreen);
  }

  final agent.CarouselSliderController carouselController = agent.CarouselSliderController();

  RxInt current = 0.obs;
}
