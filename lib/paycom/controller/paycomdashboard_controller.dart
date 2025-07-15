import 'package:get/get.dart';
import 'package:qrpay/paycom/paycom_dashboard.dart';

class PayComDashboardController extends GetxController{
  bool obscure = true;
  List data = [];


  void setObscure(){
    obscure = !obscure;
    update();
  }

}