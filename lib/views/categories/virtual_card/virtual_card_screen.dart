import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/controller/categories/virtual_card/flutter_wave_virtual_card/virtual_card_controller.dart';
import 'package:qrpay/controller/categories/virtual_card/pay_scribe_virtual_card/virtual_card_pay_scribe_controller.dart';
import 'package:qrpay/controller/categories/virtual_card/strowallet_card/strowallelt_info_controller.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/views/categories/virtual_card/pay_scribe_virtual_card/pay_scribe_virtual_screen.dart';

import '../../../controller/categories/virtual_card/stripe_card/stripe_card_controller.dart';
import '../../../controller/categories/virtual_card/sudo_virtual_card/virtual_card_sudo_controller.dart';
import '../../../language/english.dart';
import '../../../routes/routes.dart';
import '../../../widgets/appbar/appbar_widget.dart';
import 'flutter_wave_virtual_card/flutter_wave_virtual_screen.dart';
import 'stripe_card/stripe_create_card_screen.dart';
import 'strowallet_card/strowallet_card_screen.dart';
import 'sudo_virtual_card/sudo_virtual_screen.dart';

class VirtualCardScreen extends StatefulWidget {
  const VirtualCardScreen({super.key});

  @override
  State<VirtualCardScreen> createState() => _VirtualCardScreenState();
}

class _VirtualCardScreenState extends State<VirtualCardScreen> {
  late final VirtualCardController flutterWaveController;

  late final VirtualSudoCardController sudoController;

  // final dashboardController = Get.find<DashBoardController>();
  late final StripeCardController stripeCardController;

  late final VirtualStrowalletCardController strowalletCardController;

  late final VirtualPayScribeCardController payscribeCardController;

  @override
  void initState() {
    super.initState();
    flutterWaveController = Get.put(VirtualCardController());
    sudoController = Get.put(VirtualSudoCardController());
    // final dashboardController = Get.find<DashBoardController>();
    stripeCardController = Get.put(StripeCardController());
    strowalletCardController = Get.put(VirtualStrowalletCardController());
    payscribeCardController = Get.put(VirtualPayScribeCardController());
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
          appBar: AppBarWidget(
            text: Strings.virtualCard,
            homeButtonShow:
                LocalStorages.getCardType() == 'sudo' ? true : false,
            onTapAction: () {
              if (LocalStorages.getCardType() == 'sudo') {
                Get.toNamed(Routes.sudoCreateCardScreen);
              } else if (LocalStorages.getCardType() == 'flutterwave') {
                Get.toNamed(Routes.buyCardScreen);
              } else if (LocalStorages.getCardType() == 'payscribe') {
                Get.toNamed(Routes.payScribeCreateCardScreen);
              }
            },
            actionIcon: Icons.add_circle_outline_outlined,
          ),
          body: switch (LocalStorages.getCardType()) {
            'sudo' => SudoVirtualCardScreen(controller: sudoController),
            'stripe' =>
              StripeCreateCardScreen(controller: stripeCardController),
            'flutterwave' =>
              FlutterWaveVirtualCardScreen(controller: flutterWaveController),
            'payscribe' =>
              PayScribeVirtualCardScreen(controller: payscribeCardController),
            _ => StrowalletCardScreen(controller: strowalletCardController)
          }

          // LocalStorages.getCardType() == 'sudo'
          //     ? SudoVirtualCardScreen(controller: sudoController)
          //     : LocalStorages.getCardType() == 'stripe'
          //         ? StripeCreateCardScreen(
          //             controller: stripeCardController,
          //           )
          //         : LocalStorages.getCardType() == 'flutterwave'
          //             ? FlutterWaveVirtualCardScreen(
          //                 controller: flutterWaveController,
          //               )
          //             :
          //             StrowalletCardScreen(
          //                 controller: strowalletCardController,
          //               ),
          ),
    );
  }
}
