import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/paystreet/controller/psnavbar_controller.dart';

class PSBottomNavBarScreen extends StatelessWidget {
  final psBottomNavBarController = Get.put(PSNavbarController(), permanent: false);
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

  PSBottomNavBarScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => Scaffold(
        bottomNavigationBar:
        buildPCBottomNavigationMenu(context,  psBottomNavBarController),
        body: psBottomNavBarController.selectedIndex.value == 2 ?
        SingleChildScrollView(
          child: Container(
              height: 790,
              child: psBottomNavBarController
                .page[psBottomNavBarController.selectedIndex.value]
        )) :  psBottomNavBarController
            .page[psBottomNavBarController.selectedIndex.value],
      ),
    );
  }

  buildPCBottomNavigationMenu(BuildContext context, PSNavbarController psBottomNavBarController) {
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
      psBottomNavBarController.selectedIndex.value == index ?
          InkWell(
            onTap: (){
              psBottomNavBarController.selectedIndex.value = index;
            },
            child: Container(
                width: 92,
                height: 36,
                //padding: EdgeInsets.all(6),
                decoration: BoxDecoration(
                    // color: Color(0xff3629B7),
                    color: Color(0xff000000),
                    borderRadius: BorderRadius.circular(20)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Image.asset(icon, width: 20, height: 20, color: Colors.white,),
                    Text(label,
                      style: TextStyle(
                          fontFamily: 'DM Sans',
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Colors.white),)

                  ],
                )),
          ):
          InkWell(
          onTap: (){

            psBottomNavBarController.selectedIndex.value = index;

          },
          child: Image.asset(icon, width: 24, height: 24, color: Color(0xff898989),),
        );
  }





}
