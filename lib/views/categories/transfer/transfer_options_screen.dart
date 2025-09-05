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

class TransferOptionsScreen extends StatefulWidget {
  const TransferOptionsScreen({super.key});

  @override
  _TransferOptionsScreenState createState() => _TransferOptionsScreenState();
}

class _TransferOptionsScreenState extends State<TransferOptionsScreen> {
  bool _showTutorial = false;

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobileScaffold: Scaffold(
        appBar: AppBar(
          title: const Text("Transfer Options"),
          backgroundColor: Colors.transparent,
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(Icons.help_outline),
              onPressed: () => _showHelpDialog(),
            ),
          ],
        ),
        body: Stack(
          children: [
            _bodyWidget(context),
            if (_showTutorial) _buildTutorialOverlay(),
          ],
        ),
        // floatingActionButton: FloatingActionButton(
        //   mini: true,
        //   backgroundColor: CustomColor.primaryLightColor,
        //   onPressed: () => setState(() => _showTutorial = !_showTutorial),
        //   child: Icon(_showTutorial ? Icons.close : Icons.help_outline),
        // ),
      ),
    );
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Transfer Options Guide'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '💸 ZerthPay to ZerthPay',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 8),
              Text('Send money instantly to other Zerth Pay users using their phone number or username.'),
              SizedBox(height: 16),
              Text(
                '🏦 ZerthPay to Banks',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 8),
              Text('Send money directly to any Nigerian bank account. Perfect for paying friends, family, or businesses.'),
              SizedBox(height: 16),
              Text(
                '💳 ZerthPay to FCMB (MFB)',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 8),
              Text('Transfer between FCMB accounts:'),
              SizedBox(height: 4),
              Text('• My FCMB Wallet: Move funds from ZerthPay to your personal FCMB wallet'),
              Text('• FCMB to FCMB: Send to other FCMB (MFB) account holders'),
              SizedBox(height: 16),
              Text(
                '💡 Tips:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 8),
              Text('• ZerthPay transfers are instant and free'),
              Text('• Bank transfers are instant during banking hours'),
              Text('• FCMB (MFB) transfers are always instant'),
              Text('• All transfers are secured with your PIN'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it!'),
          ),
        ],
      ),
    );
  }

  Widget _buildTutorialOverlay() {
    return Container(
      color: Colors.black.withOpacity(0.8),
      child: Stack(
        children: [
          // ZerthPay to ZerthPay Tutorial
          Positioned(
            top: 120,
            left: 20,
            right: 20,
            child: _buildTutorialCard(
              '💸 ZerthPay to ZerthPay',
              'Send money instantly to other ZerthPay users. Fast, free, and secure transfers.',
              Colors.purple,
            ),
          ),
          // ZerthPay to FCMB Tutorial
          Positioned(
            top: 280,
            left: 20,
            right: 20,
            child: _buildTutorialCard(
              '💳 ZerthPay to FCMB (MFB)',
              'Transfer to FCMB (MFB) wallets. Move funds to your FCMB (MFB) account or send to other FCMB (MFB) users.',
              Colors.green,
            ),
          ),
          // Bank Transfer Tutorial
          Positioned(
            top: 440,
            left: 20,
            right: 20,
            child: _buildTutorialCard(
              '🏦 ZerthPay to Banks',
              'Send money to any Nigerian bank account. Perfect for payments and transfers.',
              Colors.blue,
            ),
          ),
          // Close button
          Positioned(
            top: 50,
            right: 20,
            child: GestureDetector(
              onTap: () => setState(() => _showTutorial = false),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close, color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTutorialCard(String title, String description, Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black87,
              height: 1.4,
            ),
          ),
        ],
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
            title: "ZERTH Pay ==>> ZERTH PAY",
            subtitle: "From ZERTH Pay Wallet to Other\nUsers ZERTH Pay Wallet",
            onTap: () {
              Get.toNamed(Routes.moneyTransferScreen);
            },
          ),
          
          verticalSpace(Dimensions.heightSize * 2),
          
          _transferOptionCard(
            context: context,
            icon: Icons.account_balance_wallet,
            title: "ZERTH Pay ==>> FCMB MFB",
            subtitle: "Transfer Money to other FCMB MFB\nBank Accounts",
            onTap: () {
              Get.to(() => const FCMBTransferOptionsScreen());
            },
          ),
          
          verticalSpace(Dimensions.heightSize * 2),
          
          _transferOptionCard(
            context: context,
            icon: Icons.account_balance,
            title: "ZERTH Pay ==>> Other Banks",
            subtitle: "Make Transfers to other Banks\nin Nigeria",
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