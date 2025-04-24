import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';
import 'package:qrpay/agentlib/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/controller/referral/referral_controller.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/views/referalScreen/referalScreen.dart';

class ReferallHistory extends StatefulWidget {
  const ReferallHistory({super.key});

  @override
  State<ReferallHistory> createState() => _ReferallHistoryState();
}

class _ReferallHistoryState extends State<ReferallHistory> {
  final service = Get.find<ReferralController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        text: "Referral Bonus History",
        onTapAction: () {
          Get.toNamed(Routes.referalScreen);
        },
      ),
      body: RefreshIndicator.adaptive(
        color: CustomColor.whiteColor,
        backgroundColor: CustomColor.primaryDarkColor,
        onRefresh: () async {
          await service.fetchReferralTrxHistory();
        },
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Obx(() => service.refferralTrxHistory.isEmpty
              ? ListView(
                  physics: AlwaysScrollableScrollPhysics(),
                  children: [
                    Container(
                      height: MediaQuery.of(context).size.height * 0.7,
                      padding: EdgeInsets.symmetric(vertical: 20.h),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.history,
                              size: 48,
                              color: CustomColor.primaryLightColor
                                  .withOpacity(0.5),
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              "No Referral History",
                              style:
                                  CustomStyle.lightHeading4TextStyle.copyWith(
                                color: CustomColor.primaryLightColor
                                    .withOpacity(0.7),
                              ),
                            ),
                            SizedBox(height: 5.h),
                            Text(
                              "Share your referral code to start earning rewards",
                              textAlign: TextAlign.center,
                              style:
                                  CustomStyle.lightHeading5TextStyle.copyWith(
                                color: CustomColor.primaryLightColor
                                    .withOpacity(0.5),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              : ListView.separated(
                  physics: AlwaysScrollableScrollPhysics(),
                  itemCount: service.refferralTrxHistory.length,
                  separatorBuilder: (context, index) => SizedBox(height: 10.h),
                  itemBuilder: (context, index) {
                    final history = service.refferralTrxHistory[index];
                    return HistoryContainer(
                      text: history?.title ?? "Unknown",
                      subText: history?.subtitle ?? "",
                      amount: history?.amount.toString() ?? "0.00",
                    );
                  },
                )),
        ),
      ),
    );
  }
}
