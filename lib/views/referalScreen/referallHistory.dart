import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';
import 'package:qrpay/agentlib/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/controller/referral/referral_controller.dart';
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
        onTapLeading: () {
          Get.back();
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
          child: Obx(() => service.referralTrxHistory.isEmpty
              ? _buildEmptyHistoryWidget(context)
              : AnimationLimiter(
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: service.referralTrxHistory.length,
                    separatorBuilder: (context, index) =>
                        SizedBox(height: 10.h),
                    itemBuilder: (context, index) {
                      final history = service.referralTrxHistory[index];
                      return AnimationConfiguration.staggeredList(
                        position: index,
                        duration: const Duration(milliseconds: 375),
                        child: SlideAnimation(
                          verticalOffset: 50.0,
                          child: FadeInAnimation(
                            child: HistoryContainer(
                              text: history?.title ?? "Unknown",
                              subText: history?.subtitle ?? "",
                              amount: history?.amount.toString() ?? "0.00",
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                )),
        ),
      ),
    );
  }

  Widget _buildEmptyHistoryWidget(BuildContext context) {
    // This ensures the pull-to-refresh works even when the list is empty.
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        Container(
          height: MediaQuery.of(context).size.height * 0.7,
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.history_toggle_off_rounded,
                size: 64,
                color: CustomColor.primaryLightColor.withOpacity(0.3),
              ),
              SizedBox(height: 20.h),
              Text(
                "No Referral History",
                style: CustomStyle.lightHeading2TextStyle.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                "When you earn referral bonuses, they will appear here.",
                textAlign: TextAlign.center,
                style: CustomStyle.lightHeading4TextStyle.copyWith(
                  color: CustomColor.primaryLightColor.withOpacity(0.7),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
