import 'package:flutter/material.dart';

import 'package:flutter/widgets.dart';
import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';

import 'package:qrpay/routes/routes.dart';

import 'package:qrpay/views/referalScreen/referalScreen.dart';
import 'package:qrpay/merchantlib/custom_assets/assets.gen.dart';

class ReferallHistory extends StatefulWidget {
  const ReferallHistory({super.key});

  @override
  State<ReferallHistory> createState() => _ReferallHistoryState();
}

class _ReferallHistoryState extends State<ReferallHistory> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 30),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(Routes.referalScreen);
                    },
                    child: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: CustomColor.blackColor, width: 2),
                          shape: BoxShape.circle),
                      child: const Center(
                        child: Padding(
                          padding: EdgeInsets.only(left: 2.5),
                          child: Icon(
                            Icons.arrow_back_ios,
                            color: CustomColor.blackColor,
                            size: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 15),
                  Text("Referral Bonus History",
                      style: CustomStyle.lightHeading3TextStyle),
                ],
              ),
            ),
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
