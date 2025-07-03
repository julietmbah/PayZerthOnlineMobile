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
    // Get the current theme
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      // backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDarkMode
                ? CustomColor.whiteColor
                : theme.colorScheme.onSurface,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Deposit Funds',
          style: isDarkMode
              ? CustomStyle.darkHeading3TextStyle
              : CustomStyle.lightHeading3TextStyle ??
                  TextStyle(
                    color: theme.colorScheme.onSurface,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          child: Padding(
            padding: EdgeInsets.all(Dimensions.paddingSize * 1),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.account_balance_wallet,
                  size: 50,
                  color: theme.primaryColor,
                ),
                SizedBox(height: Dimensions.heightSize * 2),
                Text(
                  'Choose Deposit Method',
                  style: isDarkMode
                      ? CustomStyle.darkHeading2TextStyle
                      : CustomStyle.lightHeading2TextStyle ??
                          TextStyle(
                            color: theme.colorScheme.onSurface,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: Dimensions.heightSize),
                Text(
                  'Select how you\'d like to fund your account',
                  style: isDarkMode
                      ? CustomStyle.darkHeading4TextStyle
                      : CustomStyle.lightHeading4TextStyle ??
                          TextStyle(
                            color: theme.colorScheme.onSurface.withOpacity(0.7),
                            fontSize: 14,
                          ),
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
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => DepositScreen()));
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
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(Dimensions.paddingSize * 0.5),
        decoration: BoxDecoration(
          color: isDarkMode
              ? CustomColor.primaryDarkColor.withOpacity(0.5)
              : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(Dimensions.radius * 1.5),
          border: Border.all(
            color: theme.primaryColor.withOpacity(0.3),
            width: 1,
          ),
          // Add subtle shadow for light mode
          boxShadow: !isDarkMode
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(Dimensions.paddingSize),
              decoration: BoxDecoration(
                color: theme.primaryColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(Dimensions.radius),
              ),
              child: Icon(
                icon,
                color: theme.primaryColor,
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
                    style: isDarkMode
                        ? CustomStyle.darkHeading3TextStyle
                        : CustomStyle.lightHeading3TextStyle ??
                            TextStyle(
                              color: theme.colorScheme.onSurface,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                  ),
                  SizedBox(height: Dimensions.heightSize * 0.5),
                  Text(
                    subtitle,
                    style: isDarkMode
                        ? CustomStyle.darkHeading4TextStyle
                        : CustomStyle.lightHeading4TextStyle ??
                            TextStyle(
                              color:
                                  theme.colorScheme.onSurface.withOpacity(0.7),
                              fontSize: 14,
                            ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: isDarkMode
                  ? CustomColor.whiteColor.withOpacity(0.7)
                  : theme.colorScheme.onSurface.withOpacity(0.7),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
