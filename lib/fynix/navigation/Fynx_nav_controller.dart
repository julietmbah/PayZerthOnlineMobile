import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/fynix/dashboard_page.dart';
import 'package:qrpay/fynix/profile/profile_page.dart';

import '../../views/drawer/transaction_logs_screen.dart';
import '../../views/navbar/wallets_screen.dart';


class FynxNavController extends GetxController{
 List<Widget> widgetOptions = <Widget>[
    FynxDashboard(),
    WalletsScreen(),
    TransactionLogScreen(),
   FynxProfilePage()
  ];

  void onItemTapped(int index) {
      selectedIndex.value = index;


  }
  final RxInt selectedIndex = 0.obs;

}