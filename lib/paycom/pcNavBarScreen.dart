import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/controller/navbar/navbar_controller.dart';
import 'package:qrpay/custom_assets/assets.gen.dart';
import 'package:qrpay/holypay/controller/hpnavbar_controller.dart';
import 'package:qrpay/paycom/controller/pcnavbar_controller.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/views/others/custom_image_widget.dart';
import 'package:qrpay/widgets/logo/basic_logo_widget.dart';

import '../../language/english.dart';
import '../../utils/custom_color.dart';
import '../../utils/dimensions.dart';
import '../../widgets/bottom_navbar/bottom_navber.dart';
import '../../widgets/drawer/drawer_widget.dart';
import '../../widgets/text_labels/title_heading4_widget.dart';

class PCBottomNavBarScreen extends StatelessWidget {
  final pcBottomNavBarController = Get.put(PCNavbarController(), permanent: false);
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

  PCBottomNavBarScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Scaffold(
        bottomNavigationBar:
        buildPCBottomNavigationMenu(context,  pcBottomNavBarController),
        body: pcBottomNavBarController.selectedIndex.value == 2 ?
        SingleChildScrollView(
          child: SizedBox(
              height: 790,
              child: pcBottomNavBarController
                .page[pcBottomNavBarController.selectedIndex.value]
        )) :  pcBottomNavBarController
            .page[pcBottomNavBarController.selectedIndex.value],
      ),
    );
  }

  buildPCBottomNavigationMenu(BuildContext context, PCNavbarController hpBottomNavBarController) {
    return BottomAppBar(
color: Colors.white,
        child: Container(
          height: 91,
          color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            buildBottomNavigationBarItem('assets/pcicon/home (2) 1.png','Home', 0),
            buildBottomNavigationBarItem('assets/pcicon/Group 2.png','Scan', 1),
            buildBottomNavigationBarItem('assets/hpcon/navIcon.png','History', 2),
            buildBottomNavigationBarItem('assets/pcicon/Vector2.png','More', 3),
          ]
          ),
        ));
  }

  buildBottomNavigationBarItem(String icon, String label, int index) {
    return
          pcBottomNavBarController.selectedIndex.value == index ?
          InkWell(
            onTap: (){
              pcBottomNavBarController.selectedPage(index);

            },
            child: Container(
                width: 92,
                height: 36,
                //padding: EdgeInsets.all(6),
                decoration: BoxDecoration(
                    color: const Color(0xff3629B7),
                    borderRadius: BorderRadius.circular(20)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Image.asset(icon, width: 20, height: 20, color: Colors.white,),
                    Text(label,
                      style: const TextStyle(
                          fontFamily: 'DM Sans',
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Colors.white),)

                  ],
                )),
          ):
          InkWell(
          onTap: (){

            pcBottomNavBarController.selectedPage(index);
          },
          child: Image.asset(icon, width: 24, height: 24, color: const Color(0xff898989),),
        );
  }





}
