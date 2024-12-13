import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/controller/navbar/navbar_controller.dart';
import 'package:qrpay/custom_assets/assets.gen.dart';
import 'package:qrpay/holypay/controller/hpnavbar_controller.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/views/others/custom_image_widget.dart';
import 'package:qrpay/widgets/logo/basic_logo_widget.dart';

import '../../language/english.dart';
import '../../utils/custom_color.dart';
import '../../utils/dimensions.dart';
import '../../widgets/bottom_navbar/bottom_navber.dart';
import '../../widgets/drawer/drawer_widget.dart';
import '../../widgets/text_labels/title_heading4_widget.dart';

class HPBottomNavBarScreen extends StatelessWidget {
  final hpBottomNavBarController = Get.put(HPNavbarController(), permanent: false);
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

  HPBottomNavBarScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Scaffold(
        bottomNavigationBar:
        buildHPBottomNavigationMenu(context,  hpBottomNavBarController),
        floatingActionButton: FloatingActionButton(
          onPressed: () { 
            Get.toNamed(Routes.qRCodeScreen);
          },
          backgroundColor: Color(0xffFFAE58),
          shape: CircleBorder(),
          child: Container(
            height: 56,
            width: 56,
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xffFFAE58)
            ),
            child: Image.asset('assets/hpcon/navIcon3.png', width: 24, height: 24,),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        body: hpBottomNavBarController.selectedIndex.value == 1 ?
        SingleChildScrollView(
          child: Container(
            height: 700,
            child: hpBottomNavBarController
                  .page[hpBottomNavBarController.selectedIndex.value],
          ),
        ) : hpBottomNavBarController.selectedIndex.value == 2 ?
        Padding(
          padding: const EdgeInsets.only(top: 34.0),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.only(left: Dimensions.marginSizeHorizontal),
                child: TitleHeading4Widget(
                  text: Strings.notification,
                  textAlign: TextAlign.center,
                  fontWeight: FontWeight.w500,
                  fontSize: Dimensions.headingTextSize1 * 0.8,
                  color: Get.isDarkMode
                      ? CustomColor.whiteColor
                      : CustomColor.primaryLightColor,
                ),
              ),
              Container(
                height: 535,
                child: hpBottomNavBarController
                    .page[hpBottomNavBarController.selectedIndex.value],
              )

            ],
          ),
        ): hpBottomNavBarController
            .page[hpBottomNavBarController.selectedIndex.value],
      ),
    );
  }

  buildHPBottomNavigationMenu(BuildContext context, HPNavbarController hpBottomNavBarController) {
    return BottomAppBar(
      color: Colors.white,
     child: Container(
       height: 107,
       child: Row(
         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
         children: [
           InkWell(
             onTap: (){
               hpBottomNavBarController.selectedIndex.value = 0;},
             child: Image.asset('assets/hpcon/navIcon4.png', width: 24, height: 24,
               color: hpBottomNavBarController.selectedIndex.value == 0 ? Color(0xff105D38) : Color(0xffBDBDBD),),
           ),
           InkWell(
             onTap: (){
      hpBottomNavBarController.selectedIndex.value = 1;
             },
             child: Image.asset('assets/hpcon/navIcon.png', width: 24, height: 24,
               color: hpBottomNavBarController.selectedIndex.value == 1 ? Color(0xff105D38) : Color(0xffBDBDBD),),
           ),
           InkWell(
             onTap: (){
               hpBottomNavBarController.selectedIndex.value = 2;
             },
             child: Image.asset('assets/hpcon/navIcon2.png',width: 24, height: 24,
               color: hpBottomNavBarController.selectedIndex.value == 2? Color(0xff105D38) : Color(0xffBDBDBD),),
           ),
           InkWell(
             onTap: (){
               hpBottomNavBarController.selectedIndex.value = 3;
             },
             child: Image.asset('assets/hpcon/navIcon5.png', width: 24, height: 24,
               color: hpBottomNavBarController.selectedIndex.value == 3 ? Color(0xff105D38) : Color(0xffBDBDBD),),
           ),
         ],
       )
     )
     // shape: AutomaticNotchedShape(),

    );
  }


}
