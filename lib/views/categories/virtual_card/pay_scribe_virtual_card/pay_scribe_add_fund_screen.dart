import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/controller/categories/virtual_card/pay_scribe_virtual_card/pay_scribe_adfund_controller.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/widgets/others/customInput_widget.dart/pay_scribe_add_fund_keybaord.dart';

import '../../../../language/english.dart';

class PayScribeAddFundScreen extends StatelessWidget {
  PayScribeAddFundScreen({super.key, required this.appBarTitle});

  final String appBarTitle;
  final controller = Get.put(PayScribeAddFundController());

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: AppBarWidget(text: appBarTitle),
        body: _bodyWidget(context),
      ),
    );
  }

  _bodyWidget(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        PayScribeAddFundCustomAmountWidget(
          buttonText: appBarTitle,
          onTap: () {
            debugPrint(appBarTitle);
            if (appBarTitle == Strings.addFund) {
            } else {
              controller.cardCreateProcess();
            }
          },
        ),
      ],
    );
  }
}
