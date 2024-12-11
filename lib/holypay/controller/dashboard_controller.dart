import 'package:get/get.dart';

class HolyPayDashboardController extends GetxController{
  bool obscure = true;
  List data = [];


  void setObscure(){
    obscure = !obscure;
    update();
  }

}