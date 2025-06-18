import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/views/others/custom_image_widget.dart';

import '../../custom_assets/assets.gen.dart';
import '../../utils/custom_color.dart';
import '../../utils/dimensions.dart';

// ignore_for_file: deprecated_member_use
buildBottomNavigationMenu(context, bottomNavBarController) {
  return BottomAppBar(
    elevation: 0,
    color: CustomColor.transparent,
    child: Container(
      height: Dimensions.heightSize * 5,
      margin: EdgeInsets.only(
        left: Dimensions.marginSizeHorizontal * 0.7,
        right: Dimensions.marginSizeHorizontal * 0.7,
        bottom: Dimensions.marginSizeVertical * 0.2,
      ),
      decoration: BoxDecoration(
          color: CustomColor.primaryLightColor,
          borderRadius: BorderRadius.circular(Dimensions.radius * 3.22)),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          bottomItemWidget(Assets.icon.home, bottomNavBarController, 0),
          GestureDetector(
            onTap: () {
              Get.toNamed(Routes.qRCodeScreen);
            },
            child: CircleAvatar(
              backgroundColor: CustomColor.whiteColor.withOpacity(
                0.1,
              ),
              radius: 26,
              child: CustomImageWidget(
                path: Assets.icon.scan,
                width: Dimensions.heightSize * 2.2,
                height: Dimensions.heightSize * 2.2,
              ),
            ),
          ),
          bottomItemWidget(Assets.icon.kycUpdate, bottomNavBarController, 1),
          bottomItemWidget( Assets.icon.referral, bottomNavBarController, 2),
          // GestureDetector(
          //   onTap: () {
          //     Get.toNamed(Routes.referalScreen);
          //   },
          //   child: CustomImageWidget(
          //     path: Assets.icon.profile,
          //     width: Dimensions.heightSize * 2.2,
          //     height: Dimensions.heightSize * 2.2,
          //   ),
          // )
          // bottomItemWidget(Assets.icon.profile, bottomNavBarController, 2),
           Padding(
            padding:
                EdgeInsets.only(right: Dimensions.marginSizeHorizontal * 0.6),
            child: GestureDetector(
              onTap: () {
                Get.toNamed(Routes.profileScreen);
              },
              child: CustomImageWidget(
                path: Assets.icon.profile,
                height: Dimensions.heightSize * 2,
                width: Dimensions.widthSize * 2.8,
                color: Get.isDarkMode
                    ? CustomColor.whiteColor
                    : CustomColor.whiteColor.withOpacity(
                0.1,
              ),
              ),
            ),
          )
        ],
      ),
    ),
  );
}

bottomItemWidget(var icon, bottomNavBarController, page) {
  return Expanded(
    child: GestureDetector(
      onTap: () {
        bottomNavBarController.selectedIndex.value = page;
      },
      child: SvgPicture.asset(
        icon,
        color: bottomNavBarController.selectedIndex.value == page
            ? CustomColor.whiteColor
            : CustomColor.whiteColor.withOpacity(0.4),
        height: Dimensions.iconSizeLarge,
      ),
    ),
  );
}
