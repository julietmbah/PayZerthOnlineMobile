import 'package:flutter/material.dart';

import 'package:flutter/widgets.dart';
import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';

import 'package:qrpay/routes/routes.dart';

import 'package:qrpay/views/referalScreen/referalScreen.dart';
import 'package:qrpay/merchantlib/custom_assets/assets.gen.dart';

import '../../widgets/appbar/appbar_widget.dart';

class ReferallHistory extends StatefulWidget {
  const ReferallHistory({super.key});

  @override
  State<ReferallHistory> createState() => _ReferallHistoryState();
}

class _ReferallHistoryState extends State<ReferallHistory> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBarWidget(
      text: "Referral Bonus History",
        onTapAction: (){ Get.toNamed(Routes.referalScreen);},
    ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                itemBuilder: (BuildContext context, int index) {
                  return const HistoryContainer(
                      text: "First Teansaction", subText: "Bam BAm");
                },
                separatorBuilder: (BuildContext context, int index) =>
                    SizedBox(height: 10),
                itemCount: 9,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
