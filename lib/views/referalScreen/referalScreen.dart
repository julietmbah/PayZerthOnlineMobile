import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';
import 'package:qrpay/backend/utils/custom_snackbar.dart';
import 'package:qrpay/controller/referral/referral_controller.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:share_plus/share_plus.dart';






class Referalscreen extends StatefulWidget {
  const Referalscreen({super.key});

  @override
  State<Referalscreen> createState() => _ReferalscreenState();
}

class _ReferalscreenState extends State<Referalscreen> {


  void setStatusBarColor() {
    SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      systemNavigationBarColor: CustomColor.whiteColor,   //CustomColor.primaryDarkColor,
      statusBarColor: CustomColor.primaryDarkColor,
      statusBarBrightness: Brightness.light,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
    );
  }

  void resetStatusBarColor() {
    SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.transparent, //AppColor.white,
      statusBarColor: Colors.transparent, 
      statusBarBrightness: Brightness.light,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
    );
  }


  @override
  void initState() {
    super.initState();
    setStatusBarColor();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    resetStatusBarColor();
    super.dispose();
  }


  bool _obscureText = true;

  final service = Get.find<ReferralController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.whiteColor,
      body: SafeArea(
        child: RefreshIndicator.adaptive(
          color: CustomColor.whiteColor,
          backgroundColor: CustomColor.primaryDarkColor,
          onRefresh: () => service.fetchReferrerDetails(),
          child: SingleChildScrollView(
            physics: ClampingScrollPhysics(),  // BouncingScrollPhysics(),
            scrollDirection: Axis.vertical,
            child: Column(
              children: [ 
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
                  //height: 400.h,
                  decoration: BoxDecoration(
                    color: CustomColor.primaryDarkColor,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(40.r),
                      bottomRight: Radius.circular(40.r),
                    ),
                  ),
                  child: Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 10.h),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Get.toNamed(Routes.bottomNavBarScreen);
                                },
                                child: Container(
                                  padding: EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: CustomColor.whiteColor, width: 2
                                    ),
                                    shape: BoxShape.circle
                                  ),
                                  child: Center(
                                    child: Padding(
                                      padding: EdgeInsets.only(left: 2.5.w),
                                      child: Icon(
                                        Icons.arrow_back_ios,
                                        color: CustomColor.whiteColor,
                                        size: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 15.w),
                              TitleHeading4Widget(
                                text: "Referral",
                                textAlign: TextAlign.center,
                                fontWeight: FontWeight.w500,
                                fontSize: Dimensions.headingTextSize1 * 0.8,
                                color: CustomColor.whiteColor,
                              ),
                      
                            ],
                          ),
                        ),
                        SizedBox(height: 20.h),
                        Row(
                          children: [
                            _obscureText == false
                            ? Text("#600", style: CustomStyle.darkHeading3TextStyle)
                            : Text("xxxx", style: CustomStyle.darkHeading3TextStyle),
                            const SizedBox(width: 5),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _obscureText = !_obscureText;
                                });
                              },
                              child: Icon(
                                _obscureText ? Icons.visibility_off : Icons.visibility,
                                color: CustomColor.whiteColor,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5.h),
                        Row(
                          mainAxisAlignment: mainSpaceBet,
                          children: [
                            Text(
                              "Total Rewards",
                              style: CustomStyle.darkHeading4TextStyle,
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                              decoration: BoxDecoration(
                                color: CustomColor.whiteColor,
                                borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: CustomColor.yellowColor, width: 2
                                  )
                              ),
                              child: const Center(
                                child: Text("Claim Now"),
                              ),
                            )
                          ],
                        ),
                        SizedBox(height: 20.h),
                        ReferalContainer(
                          text: 'Your Referral Link',
                        ),
                        SizedBox(height: 10.h),
                        ReferalContainer(
                          text: 'Your Referral Code',
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Copy/Share your unique link or code to refer your friends to Zerth Pay. Earn a lifetime bonus every time they use the app",
                          style: CustomStyle.darkHeading5TextStyle,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
            
            
                Padding(
                  padding: EdgeInsets.only(top: 15.h, left: 16.w, right: 16.h),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Referral Bonus History",
                            style: CustomStyle.lightHeading3TextStyle
                          ),
                                
                          GestureDetector(
                            onTap: () {},
                            child: GestureDetector(
                              onTap: () {
                                Get.toNamed(Routes.referalHistory);
                              },
                              child: Text(
                                "See More",
                                style: CustomStyle.lightHeading4TextStyle
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20.h),
                                    
                                    
                                    
                      /////////HERE///////
                                    
                      ListView.separated(
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        physics: NeverScrollableScrollPhysics(),
                        separatorBuilder: (BuildContext context, int index) => SizedBox(height: 10.h),
                        itemCount: 13,
                        itemBuilder: (BuildContext context, int index) {
                          return const HistoryContainer(
                            text: "First Teansaction", subText: "Bam BAm"
                          );
                        },
                      ),
                      //const SizedBox(height: 12)
                    ],
                  ),
                ),
            
              ]
            ),
          ),
        ),
      ),
    );
  }
}

class HistoryContainer extends StatelessWidget {
  const HistoryContainer({
    super.key,
    required this.text,
    required this.subText,
  });
  final String text;
  final String subText;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFC4C4C4)),
          borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          const CircleAvatar(
            minRadius: 30,
            backgroundColor: CustomColor.yellowColor,
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                text,
                style: CustomStyle.lightHeading3TextStyle,
              ),
              Text(
                subText,
                style: CustomStyle.lightHeading4TextStyle,
              ),
            ],
          ),
          const Spacer(),
          const Row(
            children: [Text("2.00")],
          )
        ],
      ),
    );
  }
}

class ReferalContainer extends StatelessWidget {
  const ReferalContainer({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style: CustomStyle.darkHeading4TextStyle,
        ),
        SizedBox(height: 10.h,),
        Row(
          children: [
            Container(
              height: 39,
              width: 290,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: CustomColor.whiteColor,
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(color: const Color(0xFFC4C4C4))),
              child: Row(
                children: [
                  const SizedBox(
                    width: 230,
                    child: Text(""
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Clipboard.setData(ClipboardData(
                          text:  ''))
                          .then(
                            (value) => CustomSnackBar.success(
                          'Copied',
                        ),
                      );
                    },
                    child: Icon(
                      Icons.copy,
                      size: 20,
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () {
                Share.share("This is my account");
              },
              child: Container(
                height: 29,
                decoration: BoxDecoration(
                  color: CustomColor.whiteColor,
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(
                    color: const Color(0xFFC4C4C4),
                  ),
                ),
                child: const Icon(Icons.upload),
              ),
            )
          ],
        ),
      ],
    );
  }
}
