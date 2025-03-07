import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:qrpay/Tsaro/components/c_elevated_button.dart';
import 'package:qrpay/Tsaro/constants.dart';
import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';

import '../../routes/routes.dart';

class FynxOnboardingPage extends StatefulWidget {
  const FynxOnboardingPage({super.key});

  @override
  State<FynxOnboardingPage> createState() => _FynxOnboardingPageState();
}

class _FynxOnboardingPageState extends State<FynxOnboardingPage> {
  int currentIndex = 0;
  PageController? _controller;

  @override
  void initState() {
    _controller = PageController(initialPage: 0);
    super.initState();
  }

  @override
  void dispose() {
    _controller!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldColor,
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: contents.length,
              onPageChanged: (int index) {
                setState(() {
                  currentIndex = index;
                });
              },
              itemBuilder: (_, i) {
                return RPadding(
                  padding:
                      REdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: Image.asset(
                          contents[i].image,
                          width: double.infinity,
                          fit: BoxFit.fill,
                        ),
                      ),
                      SizedBox(height: 18.h),
                      Text(contents[i].title, style: heading2),
                      SizedBox(height: 14.h),
                      Text(contents[i].discription,
                          textAlign: TextAlign.center, style: descriptionStyle),
                      SizedBox(
                        height: 113.h,
                      ),
                      Row(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              contents.length,
                              (index) => buildDot(index, context),
                            ),
                          ),
                          const Expanded(child: SizedBox()),
                          SizedBox(
                            width: 135.w,
                            child: CElevatedButton(
                              child: Text(currentIndex == contents.length - 1
                                  ? "Get Started"
                                  : "Continue"),
                              onPressed: () {
                                if (currentIndex == contents.length - 1) {
                                  Get.toNamed(Routes.tsaroSgn);
                                }
                                _controller!.nextPage(
                                  duration: const Duration(milliseconds: 100),
                                  curve: Curves.bounceIn,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Container buildDot(int index, BuildContext context) {
    return Container(
      height: 10,
      width: currentIndex == index ? 32 : 10,
      margin: const EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
        color: currentIndex == index ? secondaryColor : neutralColor,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }

  List<OnbordingContent> contents = [
    OnbordingContent(
        title: 'Spend Less, Save More',
        image: 'assets/images/onboarding_1.png',
        discription: "Fynix gives you the best rates on all spend activities. Making your financial life a bliss."
    ),
    OnbordingContent(
        title: 'Integrated & Fast Process',
        image: 'assets/images/onboarding_2.png',
        discription: "Say goodbye to slow and inconvenient processes. Do every transaction in few clicks. No TIME!"
    ),
    OnbordingContent(
        title: 'Make Purchase With Just 1 tap!',
        image: 'assets/images/onboarding_3.png',
        discription: "All your needs are integrated with just one application. Start Tapping!"
    ),
  ];

}
class OnbordingContent {
  final String image;
  final String title;
  final String discription;

  OnbordingContent({required this.image,required this.title,required this.discription});
}
