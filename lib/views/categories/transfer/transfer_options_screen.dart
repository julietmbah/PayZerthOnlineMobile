import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qrpay/routes/routes.dart';
import 'package:qrpay/utils/basic_screen_imports.dart';
import 'package:qrpay/utils/responsive_layout.dart';
import 'package:qrpay/views/categories/withdraw/withdraw_safehaven_screen.dart';
import 'package:qrpay/views/categories/withdraw/withdraw_screen.dart';
import 'package:qrpay/views/fcmb/fcmb_wallet_transfer_screen.dart';
import 'package:qrpay/views/fcmb/fcmb_to_fcmb_transfer_screen.dart';
import 'package:qrpay/widgets/appbar/appbar_widget.dart';

class TransferOptionsScreen extends StatelessWidget {
  const TransferOptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: "Transfer Options"),
        body: _bodyWidget(context),
      ),
    );
  }

  Widget _bodyWidget(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(Dimensions.paddingSize),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          verticalSpace(Dimensions.heightSize * 2),
          TitleHeading2Widget(
            text: "Choose Transfer Type",
            color: Get.isDarkMode ? Colors.white : Colors.black,
          ),
          verticalSpace(Dimensions.heightSize),
          Text(
            "Select how you want to send money",
            style: Get.isDarkMode 
                ? CustomStyle.darkHeading4TextStyle.copyWith()
                : CustomStyle.lightHeading4TextStyle.copyWith(),
          ),
          verticalSpace(Dimensions.heightSize * 3),
          
          _transferOptionCard(
            context: context,
            icon: Icons.send,
            title: "ZerthPay to ZerthPay",
            subtitle: "Send money instantly",
            onTap: () {
              Get.toNamed(Routes.moneyTransferScreen);
            },
          ),
          
          verticalSpace(Dimensions.heightSize * 2),
          
          _transferOptionCard(
            context: context,
            icon: Icons.account_balance_wallet,
            title: "ZerthPay to FCMB",
            subtitle: "Transfer to FCMB wallets",
            onTap: () {
              Get.to(() => const FCMBTransferOptionsScreen());
            },
          ),
          
          verticalSpace(Dimensions.heightSize * 2),
          
          _transferOptionCard(
            context: context,
            icon: Icons.account_balance,
            title: "ZerthPay to Banks",
            subtitle: "Send to any bank account",
            onTap: () {
              Get.toNamed(Routes.withdrawScreen);
            },
          ),
        ],
      ),
    );
  }

  Widget _transferOptionCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(Dimensions.paddingSize),
        decoration: BoxDecoration(
          color: Get.isDarkMode
              ? CustomColor.whiteColor.withOpacity(0.06)
              : CustomColor.whiteColor,
          borderRadius: BorderRadius.circular(Dimensions.radius * 1.5),
          border: Border.all(
            color: Colors.grey.withOpacity(0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(Dimensions.paddingSize * 0.6),
              decoration: BoxDecoration(
                color: CustomColor.primaryLightColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(Dimensions.radius),
              ),
              child: Icon(
                icon,
                size: Dimensions.heightSize * 1.5,
                color: CustomColor.primaryLightColor,
              ),
            ),
            horizontalSpace(Dimensions.widthSize * 0.8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Get.isDarkMode 
                        ? CustomStyle.darkHeading3TextStyle.copyWith(fontWeight: FontWeight.w600)
                        : CustomStyle.lightHeading3TextStyle.copyWith(fontWeight: FontWeight.w600),
                  ),
                  verticalSpace(Dimensions.heightSize * 0.2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Get.isDarkMode 
                        ? CustomStyle.darkHeading4TextStyle.copyWith(
                            fontSize: Dimensions.headingTextSize5,
                          )
                        : CustomStyle.lightHeading4TextStyle.copyWith(
                            fontSize: Dimensions.headingTextSize5,
                          ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.grey.withOpacity(0.5),
              size: Dimensions.iconSizeDefault * 0.6,
            ),
          ],
        ),
      ),
    );
  }
}

class FCMBTransferOptionsScreen extends StatelessWidget {
  const FCMBTransferOptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: "FCMB Transfer"),
        body: _bodyWidget(context),
      ),
    );
  }

  Widget _bodyWidget(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(Dimensions.paddingSize),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          verticalSpace(Dimensions.heightSize * 2),
          TitleHeading2Widget(
            text: "FCMB Transfer Options",
            color: Get.isDarkMode ? Colors.white : Colors.black,
          ),
          verticalSpace(Dimensions.heightSize),
          Text(
            "Choose your FCMB transfer destination",
            style: Get.isDarkMode 
                ? CustomStyle.darkHeading4TextStyle.copyWith()
                : CustomStyle.lightHeading4TextStyle.copyWith(),
          ),
          verticalSpace(Dimensions.heightSize * 3),
          
          _transferOptionCard(
            context: context,
            icon: Icons.wallet,
            title: "My FCMB Wallet",
            subtitle: "Transfer to your wallet",
            onTap: () {
              Get.to(() => const FCMBWalletTransferScreen());
            },
          ),
          
          verticalSpace(Dimensions.heightSize * 2),
          
          _transferOptionCard(
            context: context,
            icon: Icons.swap_horiz,
            title: "FCMB to FCMB",
            subtitle: "Transfer to another FCMB account",
            onTap: () {
              Get.to(() => const FCMBToFCMBTransferScreen());
            },
          ),
        ],
      ),
    );
  }

  Widget _transferOptionCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(Dimensions.paddingSize),
        decoration: BoxDecoration(
          color: Get.isDarkMode
              ? CustomColor.whiteColor.withOpacity(0.06)
              : CustomColor.whiteColor,
          borderRadius: BorderRadius.circular(Dimensions.radius * 1.5),
          border: Border.all(
            color: Colors.grey.withOpacity(0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(Dimensions.paddingSize * 0.6),
              decoration: BoxDecoration(
                color: CustomColor.primaryLightColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(Dimensions.radius),
              ),
              child: Icon(
                icon,
                size: Dimensions.heightSize * 1.5,
                color: CustomColor.primaryLightColor,
              ),
            ),
            horizontalSpace(Dimensions.widthSize * 0.8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Get.isDarkMode 
                        ? CustomStyle.darkHeading3TextStyle.copyWith(fontWeight: FontWeight.w600)
                        : CustomStyle.lightHeading3TextStyle.copyWith(fontWeight: FontWeight.w600),
                  ),
                  verticalSpace(Dimensions.heightSize * 0.2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Get.isDarkMode 
                        ? CustomStyle.darkHeading4TextStyle.copyWith(
                            fontSize: Dimensions.headingTextSize5,
                          )
                        : CustomStyle.lightHeading4TextStyle.copyWith(
                            fontSize: Dimensions.headingTextSize5,
                          ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.grey.withOpacity(0.5),
              size: Dimensions.iconSizeDefault * 0.6,
            ),
          ],
        ),
      ),
    );
  }
}

class MyFCMBTransferScreen extends StatelessWidget {
  const MyFCMBTransferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: const AppBarWidget(text: "My FCMB Transfer"),
        body: _bodyWidget(context),
      ),
    );
  }

  Widget _bodyWidget(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(Dimensions.paddingSize),
      child: Column(
        children: [
          verticalSpace(Dimensions.heightSize * 2),
          Container(
            padding: EdgeInsets.all(Dimensions.paddingSize),
            decoration: BoxDecoration(
              color: CustomColor.primaryLightColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(Dimensions.radius),
              border: Border.all(
                color: CustomColor.primaryLightColor.withOpacity(0.3),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: CustomColor.primaryLightColor,
                ),
                horizontalSpace(Dimensions.widthSize),
                Expanded(
                  child: Text(
                    "You will be redirected to complete the transfer to your FCMB wallet account",
                    style: TextStyle(
                      color: CustomColor.primaryLightColor,
                      fontSize: Dimensions.headingTextSize5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          verticalSpace(Dimensions.heightSize * 3),
          PrimaryButton(
            title: "Continue to Transfer",
            onPressed: () {
              Get.to(() =>
              
            WithdrawScreen   (autoFill: true));
            },
          ),
        ],
      ),
    );
  }
}