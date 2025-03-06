import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/Tsaro/dashboard_page.dart';
import 'package:qrpay/Tsaro/profile/profile_page.dart';

import '../../views/drawer/transaction_logs_screen.dart';
import '../../views/navbar/wallets_screen.dart';


class TsaroNavController extends GetxController{
 List<Widget> widgetOptions = <Widget>[
    TsaroDashboard(),
    WalletsScreen(),
    TransactionLogScreen(),
    ProfilePage()
  ];

  void onItemTapped(int index) {
      selectedIndex.value = index;


  }
  final RxInt selectedIndex = 0.obs;

}