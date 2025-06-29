
// crypto_minimum_amount_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/utils/custom_color.dart';
import 'package:qrpay/utils/custom_style.dart';
import 'package:qrpay/utils/dimensions.dart';
import 'package:qrpay/views/categories/add_money/deposit/cryptoDepositProvider.dart';
import 'package:qrpay/views/categories/add_money/deposit/cryptoDepositScreen.dart';


class CryptoMinimumAmountScreen extends StatefulWidget {
  final CryptoCurrency currency;

  const CryptoMinimumAmountScreen({
    Key? key,
    required this.currency,
  }) : super(key: key);

  @override
  _CryptoMinimumAmountScreenState createState() =>
      _CryptoMinimumAmountScreenState();
}

class _CryptoMinimumAmountScreenState extends State<CryptoMinimumAmountScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<CryptoDepositProvider>()
          .fetchMinimumAmount(widget.currency.id);
    });
  }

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
          '${widget.currency.name} Deposit',
          style: CustomStyle.darkHeading3TextStyle,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          // decoration: CustomStyle.screenGradientBG2,
          child: Consumer<CryptoDepositProvider>(
            builder: (context, provider, child) {
              if (provider.isLoading) {
                return Center(
                  child: Column(
                      mainAxisSize: MainAxisSize.min, 

                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(
                        color: CustomColor.primaryLightColor,
                      ),
                      SizedBox(height: Dimensions.heightSize * 2),
                      Text(
                        'Getting minimum amount...',
                        style: CustomStyle.darkHeading4TextStyle,
                      ),
                    ],
                  ),
                );
              }
        
              if (provider.error.isNotEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: CustomColor.yellowColor,
                        size: 60,
                      ),
                      SizedBox(height: Dimensions.heightSize),
                      Text(
                        'Error loading minimum amount',
                        style: CustomStyle.darkHeading3TextStyle,
                      ),
                      SizedBox(height: Dimensions.heightSize),
                      Text(
                        provider.error,
                        style: CustomStyle.darkHeading4TextStyle,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: Dimensions.heightSize * 2),
                      ElevatedButton(
                        onPressed: () {
                          provider.clearError();
                          provider.fetchMinimumAmount(widget.currency.id);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: CustomColor.primaryLightColor,
                          padding: EdgeInsets.symmetric(
                            horizontal: Dimensions.paddingSize * 2,
                            vertical: Dimensions.paddingSize,
                          ),
                        ),
                        child: Text(
                          'Retry',
                          style: CustomStyle.whiteTextStyle,
                        ),
                      ),
                    ],
                  ),
                );
              }
        
              final minimumAmount = provider.minimumAmount;
              if (minimumAmount == null) {
                return Center(
                  child: Text(
                    'No data available',
                    style: CustomStyle.darkHeading3TextStyle,
                  ),
                );
              }
        
              return Padding(
                padding: EdgeInsets.all(Dimensions.paddingSize * 1.5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Currency Info Card
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(Dimensions.paddingSize * 2),
                      decoration: BoxDecoration(
                        color: CustomColor.primaryDarkColor.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(Dimensions.radius),
                        border: Border.all(
                          color: CustomColor.primaryLightColor.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: CustomColor.primaryLightColor.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(40),
                            ),
                            child: Center(
                              child: Text(
                                widget.currency.icon,
                                style: TextStyle(
                                  color: CustomColor.primaryLightColor,
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: Dimensions.heightSize),
                          Text(
                            widget.currency.name,
                            style: CustomStyle.darkHeading2TextStyle,
                          ),
                          SizedBox(height: Dimensions.heightSize * 0.5),
                          Text(
                            widget.currency.symbol,
                            style: CustomStyle.darkHeading4TextStyle,
                          ),
                        ],
                      ),
                    ),
        
                    SizedBox(height: Dimensions.heightSize * 3),
        
                    // Minimum Amount Info

                    Text(
                      'Minimum Deposit Information',
                      style: CustomStyle.darkHeading3TextStyle,
                    ),
                    
                    SizedBox(height: Dimensions.heightSize * 1.5),
                    _buildInfoRow('Minimum Amount : ', '${minimumAmount.minAmount.toStringAsFixed(2)} ${widget.currency.symbol}'),
                    _buildInfoRow('Fiat Equivalent : ', '\$${minimumAmount.fiatEquivalent.toStringAsFixed(2)}'),
                    _buildInfoRow('NGN Conversion : ', '₦${minimumAmount.ngnConversion.toStringAsFixed(2)}'),
        
SizedBox(height:20) ,       
                    // Continue Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CryptoDepositScreen(
                                currency: widget.currency,
                                minimumAmount: minimumAmount,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: CustomColor.primaryLightColor,
                          padding: EdgeInsets.symmetric(
                            vertical: Dimensions.paddingSize * 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(Dimensions.radius),
                          ),
                        ),
                        child: Text(
                          'Continue to Deposit',
                          style: CustomStyle.whiteTextStyle,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Container(
      margin: EdgeInsets.only(bottom: Dimensions.heightSize),
      padding: EdgeInsets.all(Dimensions.paddingSize * 1),
      decoration: BoxDecoration(
        color: CustomColor.primaryDarkColor.withOpacity(0.3),
        borderRadius: BorderRadius.circular(Dimensions.radius * 0.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: CustomStyle.darkHeading4TextStyle,
          ),
          Text(
            value,
            style: CustomStyle.darkHeading5TextStyle,
          ),
        ],
      ),
    );
  }
}