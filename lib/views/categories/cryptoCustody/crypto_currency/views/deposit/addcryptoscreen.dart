import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/route_manager.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/utils/custom_color.dart';
import 'package:qrpay/views/categories/cryptoCustody/provider/cryptoProv.dart';
import 'package:url_launcher/url_launcher.dart';

class Depositcryptoscreendetails extends StatefulWidget {
  final Map<String, dynamic> currency;

  const Depositcryptoscreendetails({
    super.key,
    required this.currency,
  });

  @override
  State<Depositcryptoscreendetails> createState() =>
      _DepositcryptoscreendetailsState();
}

class _DepositcryptoscreendetailsState
    extends State<Depositcryptoscreendetails> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _currencyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _currencyController.text = widget.currency['name'] ?? '';
  }

  Future<void> _handleDeposit() async {
    if (_amountController.text.trim().isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter an amount',
        backgroundColor: CustomColor.redColor,
        colorText: CustomColor.whiteColor,
      );
      return;
    }

    final cryptoProvider = Provider.of<CryptoProvider>(context, listen: false);
    final token = LocalStorages.getToken();

    if (token == null) {
      Get.snackbar(
        'Error',
        'Authentication required',
        backgroundColor: CustomColor.redColor,
        colorText: CustomColor.whiteColor,
      );
      return;
    }

    final checkoutUrl = await cryptoProvider.fundAccount(
      token: token,
      currency: widget.currency['symbol'].toString().toLowerCase(),
      amount: _amountController.text.trim(),
    );

    if (checkoutUrl != null) {
      await _launchUrl(checkoutUrl);
    } else {
      Get.snackbar(
        'Error',
        'Failed to initiate deposit',
        backgroundColor: CustomColor.redColor,
        colorText: CustomColor.whiteColor,
      );
    }
  }

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      Get.snackbar(
        'Error',
        'Could not launch payment page',
        backgroundColor: CustomColor.redColor,
        colorText: CustomColor.whiteColor,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    var h = MediaQuery.of(context).size.height;
    var w = MediaQuery.of(context).size.width;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? CustomColor.primaryBGDarkColor
          : CustomColor.primaryBGLightColor,
      appBar: AppBar(
        backgroundColor: isDark
            ? CustomColor.primaryDarkColor
            : CustomColor.primaryLightColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: CustomColor.whiteColor),
          onPressed: () => Get.back(),
        ),
        centerTitle: true,
        title: Text(
          'Deposit ${widget.currency['name']}',
          style: const TextStyle(
            color: CustomColor.whiteColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Consumer<CryptoProvider>(
        builder: (context, cryptoProvider, child) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(w * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Crypto Selection Card
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(w * 0.04),
                  margin: EdgeInsets.only(bottom: h * 0.03),
                  decoration: BoxDecoration(
                    color: isDark
                        ? CustomColor.secondaryDarkColor
                        : CustomColor.whiteColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      // Crypto Icon
                      Container(
                        width: w * 0.14,
                        height: w * 0.14,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isDark
                              ? CustomColor.primaryDarkColor.withOpacity(0.2)
                              : CustomColor.primaryLightColor.withOpacity(0.2),
                          image: widget.currency['image'] != null
                              ? DecorationImage(
                                  image:
                                      NetworkImage(widget.currency['image']!),
                                  fit: BoxFit.cover,
                                )
                              : null,
                        ),
                        child: widget.currency['image'] == null
                            ? Center(
                                child: Text(
                                  widget.currency['symbol']?.substring(0, 1) ??
                                      '?',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: w * 0.06,
                                    color: isDark
                                        ? CustomColor.primaryDarkColor
                                        : CustomColor.primaryLightColor,
                                  ),
                                ),
                              )
                            : null,
                      ),
                      SizedBox(width: w * 0.04),

                      // Crypto Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.currency['name'] ?? 'Unknown',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: w * 0.045,
                                color: isDark
                                    ? CustomColor.whiteColor
                                    : CustomColor.primaryLightTextColor,
                              ),
                            ),
                            SizedBox(height: h * 0.005),
                            Text(
                              'Balance: ${(widget.currency['amount'] ?? 0.0).toStringAsFixed(4)} ${widget.currency['symbol']}',
                              style: TextStyle(
                                color: isDark
                                    ? CustomColor.whiteColor.withOpacity(0.7)
                                    : CustomColor.primaryLightTextColor
                                        .withOpacity(0.7),
                                fontSize: w * 0.035,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Amount Input
                Text(
                  'Amount to Deposit',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: w * 0.04,
                    color: isDark
                        ? CustomColor.whiteColor
                        : CustomColor.primaryLightTextColor,
                  ),
                ),
                SizedBox(height: h * 0.015),
                Container(
                  decoration: BoxDecoration(
                    color: isDark
                        ? CustomColor.secondaryDarkColor
                        : CustomColor.whiteColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _amountController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    style: TextStyle(
                      color: isDark
                          ? CustomColor.whiteColor
                          : CustomColor.primaryLightTextColor,
                      fontSize: w * 0.045,
                    ),
                    decoration: InputDecoration(
                      hintText: '0.00',
                      hintStyle: TextStyle(
                        color: isDark
                            ? CustomColor.whiteColor.withOpacity(0.5)
                            : CustomColor.primaryLightTextColor
                                .withOpacity(0.5),
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(w * 0.04),
                      prefixIcon: Icon(
                        Icons.monetization_on_outlined,
                        color: isDark
                            ? CustomColor.whiteColor.withOpacity(0.7)
                            : CustomColor.primaryLightColor.withOpacity(0.7),
                      ),
                      suffixIcon: TextButton(
                        onPressed: () {
                          _amountController.text =
                              (widget.currency['amount'] ?? 0.0)
                                  .toStringAsFixed(4);
                        },
                        child: Text(
                          'MAX',
                          style: TextStyle(
                            color: isDark
                                ? CustomColor.primaryDarkColor
                                : CustomColor.primaryLightColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: h * 0.02),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'Available: ${(widget.currency['amount'] ?? 0.0).toStringAsFixed(4)} ${widget.currency['symbol']}',
                    style: TextStyle(
                      color: isDark
                          ? CustomColor.whiteColor.withOpacity(0.7)
                          : CustomColor.primaryLightTextColor.withOpacity(0.7),
                      fontSize: w * 0.035,
                    ),
                  ),
                ),
                SizedBox(height: h * 0.05),

                // Deposit Button
                SizedBox(
                  width: double.infinity,
                  height: h * 0.07,
                  child: ElevatedButton(
                    onPressed: cryptoProvider.isLoading ? null : _handleDeposit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark
                          ? CustomColor.primaryDarkColor
                          : CustomColor.primaryLightColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                    child: cryptoProvider.isLoading
                        ? const CircularProgressIndicator(
                            color: CustomColor.whiteColor,
                          )
                        : Text(
                            'Deposit ${widget.currency['symbol']}',
                            style: TextStyle(
                              color: CustomColor.whiteColor,
                              fontSize: w * 0.04,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
