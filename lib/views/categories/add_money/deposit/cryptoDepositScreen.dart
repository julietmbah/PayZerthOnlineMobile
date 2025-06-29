

// crypto_deposit_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/utils/custom_color.dart';
import 'package:qrpay/utils/custom_style.dart';
import 'package:qrpay/utils/dimensions.dart';
import 'package:qrpay/views/categories/add_money/deposit/cryptoDepositProvider.dart';
import 'package:qrpay/views/categories/add_money/deposit/cryptoDepositScreen.dart';

class CryptoDepositScreen extends StatefulWidget {
  final CryptoCurrency currency;
  final MinimumAmountData minimumAmount;

  const CryptoDepositScreen({
    Key? key,
    required this.currency,
    required this.minimumAmount,
  }) : super(key: key);

  @override
  _CryptoDepositScreenState createState() => _CryptoDepositScreenState();
}

class _CryptoDepositScreenState extends State<CryptoDepositScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  String _selectedWalletCurrency = 'NGN';
  
  final List<String> _walletCurrencies = ['NGN', 'USD', 'EUR', 'GBP'];

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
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
          'Deposit ${widget.currency.name}',
          style: CustomStyle.darkHeading3TextStyle,
        ),
        centerTitle: true,
      ),
      body: Container(
        // decoration: CustomStyle.screenGradientBG2,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(Dimensions.paddingSize * 1.5),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Currency Info Card
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(Dimensions.paddingSize * 1.5),
                  decoration: BoxDecoration(
                    color: CustomColor.primaryDarkColor.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(Dimensions.radius),
                    border: Border.all(
                      color: CustomColor.primaryLightColor.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: CustomColor.primaryLightColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Center(
                          child: Text(
                            widget.currency.icon,
                            style: TextStyle(
                              color: CustomColor.primaryLightColor,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: Dimensions.widthSize * 1.5),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.currency.name,
                              style: CustomStyle.darkHeading3TextStyle,
                            ),
                            SizedBox(height: Dimensions.heightSize * 0.5),
                            Text(
                              'Min: ${widget.minimumAmount.minAmount.toStringAsFixed(8)} ${widget.currency.symbol}',
                              style: CustomStyle.darkHeading4TextStyle,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: Dimensions.heightSize * 3),

                // Wallet Currency Selection
                Text(
                  'Wallet Currency',
                  style: CustomStyle.labelTextStyle,
                ),
                SizedBox(height: Dimensions.heightSize),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSize),
                  decoration: BoxDecoration(
                    color: CustomColor.primaryDarkColor.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(Dimensions.radius),
                    border: Border.all(
                      color: CustomColor.primaryLightColor.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedWalletCurrency,
                      isExpanded: true,
                      dropdownColor: CustomColor.primaryDarkColor,
                      style: CustomStyle.darkHeading5TextStyle,
                      icon: Icon(
                        Icons.arrow_drop_down,
                        color: CustomColor.whiteColor,
                      ),
                      onChanged: (String? newValue) {
                        setState(() {
                          _selectedWalletCurrency = newValue!;
                        });
                      },
                      items: _walletCurrencies.map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                    ),
                  ),
                ),

                SizedBox(height: Dimensions.heightSize * 2),

                // Amount Input
                Text(
                  'Amount (${widget.currency.symbol})',
                  style: CustomStyle.labelTextStyle,
                ),
                SizedBox(height: Dimensions.heightSize),
                TextFormField(
                  controller: _amountController,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,8}')),
                  ],
                  style: CustomStyle.darkHeading5TextStyle,
                  decoration: InputDecoration(
                    hintText: 'Enter amount',
                    hintStyle: CustomStyle.darkHeading4TextStyle,
                    filled: true,
                    fillColor: CustomColor.primaryDarkColor.withOpacity(0.3),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(Dimensions.radius),
                      borderSide: BorderSide(
                        color: CustomColor.primaryLightColor.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(Dimensions.radius),
                      borderSide: BorderSide(
                        color: CustomColor.primaryLightColor.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(Dimensions.radius),
                      borderSide: BorderSide(
                        color: CustomColor.primaryLightColor,
                        width: 2,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(Dimensions.radius),
                      borderSide: BorderSide(
                        color: CustomColor.yellowColor,
                        width: 1,
                      ),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(Dimensions.radius),
                      borderSide: BorderSide(
                        color: CustomColor.yellowColor,
                        width: 2,
                      ),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        Icons.clear,
                        color: CustomColor.whiteColor.withOpacity(0.7),
                      ),
                      onPressed: () {
                        _amountController.clear();
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter an amount';
                    }
                    final amount = double.tryParse(value);
                    if (amount == null) {
                      return 'Please enter a valid amount';
                    }
                    if (amount < widget.minimumAmount.minAmount) {
                      return 'Amount must be at least ${widget.minimumAmount.minAmount.toStringAsFixed(8)} ${widget.currency.symbol}';
                    }
                    return null;
                  },
                ),

                SizedBox(height: Dimensions.heightSize),

                // Quick Amount Buttons
                Row(
                  children: [
                    _buildQuickAmountButton('Min', widget.minimumAmount.minAmount),
                    SizedBox(width: Dimensions.widthSize),
                    _buildQuickAmountButton('0.01', 0.01),
                    SizedBox(width: Dimensions.widthSize),
                    _buildQuickAmountButton('0.1', 0.1),
                    SizedBox(width: Dimensions.widthSize),
                    _buildQuickAmountButton('1.0', 1.0),
                  ],
                ),

                SizedBox(height: Dimensions.heightSize * 3),

                // Important Information Card
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(Dimensions.paddingSize * 1.5),
                  decoration: BoxDecoration(
                    color: CustomColor.yellowColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(Dimensions.radius),
                    border: Border.all(
                      color: CustomColor.yellowColor.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: CustomColor.yellowColor,
                            size: 20,
                          ),
                          SizedBox(width: Dimensions.widthSize),
                          Text(
                            'Important Information',
                            style: CustomStyle.yellowTextStyle,
                          ),
                        ],
                      ),
                      SizedBox(height: Dimensions.heightSize),
                      Text(
                        '• Minimum deposit: ${widget.minimumAmount.minAmount.toStringAsFixed(8)} ${widget.currency.symbol}\n'
                        '• Network fees may apply\n'
                        '• Deposits typically take 10-30 minutes to confirm\n'
                        '• Double-check all details before confirming',
                        style: CustomStyle.darkHeading4TextStyle,
                      ),
                    ],
                  ),
                ),

                SizedBox(height: Dimensions.heightSize * 4),

                // Submit Button
                Consumer<CryptoDepositProvider>(
                  builder: (context, provider, child) {
                    return SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: provider.isLoading ? null : _submitDeposit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: CustomColor.primaryLightColor,
                          disabledBackgroundColor: CustomColor.primaryLightColor.withOpacity(0.5),
                          padding: EdgeInsets.symmetric(
                            vertical: Dimensions.paddingSize * 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(Dimensions.radius),
                          ),
                        ),
                        child: provider.isLoading
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      color: CustomColor.whiteColor,
                                      strokeWidth: 2,
                                    ),
                                  ),
                                  SizedBox(width: Dimensions.widthSize),
                                  Text(
                                    'Processing...',
                                    style: CustomStyle.whiteTextStyle,
                                  ),
                                ],
                              )
                            : Text(
                                'Confirm Deposit',
                                style: CustomStyle.whiteTextStyle,
                              ),
                      ),
                    );
                  },
                ),

                SizedBox(height: Dimensions.heightSize * 2),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickAmountButton(String label, double amount) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          _amountController.text = amount.toStringAsFixed(8);
        },
        child: Container(
          padding: EdgeInsets.symmetric(
            vertical: Dimensions.paddingSize * 0.8,
          ),
          decoration: BoxDecoration(
            color: CustomColor.primaryDarkColor.withOpacity(0.3),
            borderRadius: BorderRadius.circular(Dimensions.radius * 0.5),
            border: Border.all(
              color: CustomColor.primaryLightColor.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Text(
            label,
            style: CustomStyle.darkHeading5TextStyle,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  void _submitDeposit() async {
    if (_formKey.currentState!.validate()) {
      final amount = double.parse(_amountController.text);
      
      // Show confirmation dialog
      final confirm = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            backgroundColor: CustomColor.primaryDarkColor,
            title: Text(
              'Confirm Deposit',
              style: CustomStyle.darkHeading3TextStyle,
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Please confirm your deposit details:',
                  style: CustomStyle.darkHeading4TextStyle,
                ),
                SizedBox(height: Dimensions.heightSize),
                _buildConfirmationRow('Currency:', widget.currency.name),
                _buildConfirmationRow('Amount:', '${amount.toStringAsFixed(8)} ${widget.currency.symbol}'),
                _buildConfirmationRow('Wallet Currency:', _selectedWalletCurrency),
                SizedBox(height: Dimensions.heightSize),
                Text(
                  'This action cannot be undone.',
                  style: CustomStyle.yellowTextStyle,
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(
                  'Cancel',
                  style: CustomStyle.darkHeading5TextStyle,
                ),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: CustomColor.primaryLightColor,
                ),
                child: Text(
                  'Confirm',
                  style: CustomStyle.whiteTextStyle,
                ),
              ),
            ],
          );
        },
      );

      if (confirm == true) {
        final success = await context.read<CryptoDepositProvider>().submitDeposit(
          walletCurrency: _selectedWalletCurrency,
          assets: widget.currency.id,
          amount: amount,
        );

        if (success) {
          // Show success dialog
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (BuildContext context) {
              return AlertDialog(
                backgroundColor: CustomColor.primaryDarkColor,
                title: Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: 30,
                    ),
                    SizedBox(width: Dimensions.widthSize),
                    Text(
                      'Success!',
                      style: CustomStyle.darkHeading3TextStyle,
                    ),
                  ],
                ),
                content: Text(
                  'Your deposit request has been submitted successfully. You will receive a confirmation shortly.',
                  style: CustomStyle.darkHeading4TextStyle,
                ),
                actions: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).pop();
                      Navigator.of(context).pop();
                      Navigator.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: CustomColor.primaryLightColor,
                    ),
                    child: Text(
                      'Done',
                      style: CustomStyle.whiteTextStyle,
                    ),
                  ),
                ],
              );
            },
          );
        } else {
          // Show error dialog
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                backgroundColor: CustomColor.primaryDarkColor,
                title: Row(
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: CustomColor.yellowColor,
                      size: 30,
                    ),
                    SizedBox(width: Dimensions.widthSize),
                    Text(
                      'Error',
                      style: CustomStyle.darkHeading3TextStyle,
                    ),
                  ],
                ),
                content: Text(
                  context.read<CryptoDepositProvider>().error.isEmpty
                      ? 'Failed to process deposit. Please try again.'
                      : context.read<CryptoDepositProvider>().error,
                  style: CustomStyle.darkHeading4TextStyle,
                ),
                actions: [
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: CustomColor.primaryLightColor,
                    ),
                    child: Text(
                      'OK',
                      style: CustomStyle.whiteTextStyle,
                    ),
                  ),
                ],
              );
            },
          );
        }
      }
    }
  }

  Widget _buildConfirmationRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: Dimensions.heightSize * 0.5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: CustomStyle.darkHeading5TextStyle,
          ),
          Text(
            value,
            style: CustomStyle.darkHeading5TextStyle.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
