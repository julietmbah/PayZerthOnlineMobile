import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/utils/custom_color.dart';
import 'package:qrpay/utils/custom_style.dart';
import 'package:qrpay/utils/dimensions.dart';
import 'package:qrpay/views/categories/add_money/add_money_screen.dart';
import 'package:qrpay/views/categories/add_money/deposit/cryptoDepositProvider.dart';
import 'package:qrpay/views/categories/add_money/deposit/cryptoDepositScreen.dart';
import 'package:qrpay/views/categories/add_money/deposit/currenciesScreen.dart';

class DepositTypeSelectionScreen extends StatelessWidget {
  const DepositTypeSelectionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.primaryBGDarkColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: CustomColor.whiteColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Deposit Funds',
          style: CustomStyle.darkHeading3TextStyle,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          // decoration: CustomStyle.screenGradientBG2,
          child: Padding(
            padding: EdgeInsets.all(Dimensions.paddingSize * 1),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.account_balance_wallet,
                  size: 50,
                  color: CustomColor.primaryLightColor,
                ),
                SizedBox(height: Dimensions.heightSize * 2),
                Text(
                  'Choose Deposit Method',
                  style: CustomStyle.darkHeading2TextStyle,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: Dimensions.heightSize),
                Text(
                  'Select how you\'d like to fund your account',
                  style: CustomStyle.darkHeading4TextStyle,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: Dimensions.heightSize * 4),
                
                // Naira Deposit Option
                _buildDepositOption(
                  context,
                  icon: Icons.money,
                  title: 'Naira Deposit',
                  subtitle: 'Deposit using Nigerian Naira',
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => DepositScreen()));
                  },
                ),
                
                SizedBox(height: Dimensions.heightSize * 2),
                
                // Crypto Deposit Option
                _buildDepositOption(
                  context,
                  icon: Icons.currency_bitcoin,
                  title: 'Crypto Deposit',
                  subtitle: 'Deposit using cryptocurrencies',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CryptoCurrenciesScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDepositOption(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(Dimensions.paddingSize * 0.5),
        decoration: BoxDecoration(
          color: CustomColor.primaryDarkColor.withOpacity(0.5),
          borderRadius: BorderRadius.circular(Dimensions.radius * 1.5),
          border: Border.all(
            color: CustomColor.primaryLightColor.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(Dimensions.paddingSize),
              decoration: BoxDecoration(
                color: CustomColor.primaryLightColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(Dimensions.radius),
              ),
              child: Icon(
                icon,
                color: CustomColor.primaryLightColor,
                size: 30,
              ),
            ),
            SizedBox(width: Dimensions.widthSize * 2),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: CustomStyle.darkHeading3TextStyle,
                  ),
                  SizedBox(height: Dimensions.heightSize * 0.5),
                  Text(
                    subtitle,
                    style: CustomStyle.darkHeading4TextStyle,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: CustomColor.whiteColor.withOpacity(0.7),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
