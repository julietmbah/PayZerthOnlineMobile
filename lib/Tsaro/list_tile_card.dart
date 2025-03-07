import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:qrpay/Tsaro/constants.dart';
import 'package:qrpay/language/language_controller.dart';


class ListTileCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final Function()? onTap;
  ListTileCard({
    required this.iconPath,
    required this.title,
    required this.onTap,
    super.key});


  final languageController = Get.put(LanguageController());
  @override
  Widget build(BuildContext context) {
    return  Container(
            padding: REdgeInsets.symmetric(horizontal: 16.w, vertical: 5.h),
            decoration: BoxDecoration(
              color: primarySurfaceColor,
              borderRadius: BorderRadius.all(
                Radius.circular(6.r)
              )
            ),
      child: ListTile(
                onTap: onTap,
                contentPadding: REdgeInsets.all(0),
                leading: SvgPicture.asset(iconPath,color: primaryColor,),
                title: Text( languageController.getTranslation(title),
                style: smallTextStyle,
                ),
                trailing: Icon(Icons.arrow_forward_ios,
                color: primaryColor,
                size: 15.r,
                ),
              ),
    );
  }
}