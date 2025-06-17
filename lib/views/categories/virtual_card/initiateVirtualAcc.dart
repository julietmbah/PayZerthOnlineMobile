import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/userProviders/virtualAccProv.dart';
import 'package:qrpay/views/profile/update_kyc_screen.dart';

import '../../../utils/custom_color.dart';

class InitiateCreateResponse {
  final String message;
  final InitiateData? data;
  final int? statusCode;

  InitiateCreateResponse({
    required this.message,
    this.data,
    this.statusCode,
  });

  factory InitiateCreateResponse.fromJson(Map<String, dynamic> json) {
    return InitiateCreateResponse(
      message: json['message'],
      data: json['data'] != null ? InitiateData.fromJson(json['data']) : null,
      statusCode: json['statusCode'],
    );
  }
}

class InitiateData {
  final String verifyClientId;
  final String verifyClientType;

  InitiateData({
    required this.verifyClientId,
    required this.verifyClientType,
  });

  factory InitiateData.fromJson(Map<String, dynamic> json) {
    return InitiateData(
      verifyClientId: json['verify_client_id'],
      verifyClientType: json['verify_client_type'],
    );
  }
}

class VirtualAccountResponse {
  final dynamic message;
  final AccountDetails accountDetails;

  VirtualAccountResponse({
    required this.message,
    required this.accountDetails,
  });

  factory VirtualAccountResponse.fromJson(Map<String, dynamic> json) {
    return VirtualAccountResponse(
      message: json['message'],
      accountDetails: AccountDetails.fromJson(json['Account Details']),
    );
  }
}

class AccountDetails {
  final FcmbWallet fcmbWallet;
  final SafeHavenVirtualAccount safeHavenVirtualAccount;

  AccountDetails({
    required this.fcmbWallet,
    required this.safeHavenVirtualAccount,
  });

  factory AccountDetails.fromJson(Map<String, dynamic> json) {
    return AccountDetails(
      fcmbWallet: FcmbWallet.fromJson(json['fcmb_wallet']),
      safeHavenVirtualAccount:
          SafeHavenVirtualAccount.fromJson(json['safe_haven_virtual_account']),
    );
  }
}

class FcmbWallet {
  final String accountNumber;
  final int walletTier;
  final double balance;
  final int currencyId;

  FcmbWallet({
    required this.accountNumber,
    required this.walletTier,
    required this.balance,
    required this.currencyId,
  });

  factory FcmbWallet.fromJson(Map<String, dynamic> json) {
    return FcmbWallet(
      accountNumber: json['account_number'],
      walletTier: json['wallet_tier'],
      balance: json['balance'].toDouble(),
      currencyId: json['currency_id'],
    );
  }
}

class SafeHavenVirtualAccount {
  final String accountName;
  final String accountNumber;
  final String accountType;
  final double availableBalance;
  final String currency;
  final String provider;
  final String referenceCode;

  SafeHavenVirtualAccount({
    required this.accountName,
    required this.accountNumber,
    required this.accountType,
    required this.availableBalance,
    required this.currency,
    required this.provider,
    required this.referenceCode,
  });

  factory SafeHavenVirtualAccount.fromJson(Map<String, dynamic> json) {
    return SafeHavenVirtualAccount(
      accountName: json['account_name'],
      accountNumber: json['account_number'],
      accountType: json['account_type'],
      availableBalance: json['available_balance'].toDouble(),
      currency: json['currency'],
      provider: json['provider'],
      referenceCode: json['reference_code'],
    );
  }
}

class VirtualAccountScreen extends StatefulWidget {
  const VirtualAccountScreen({super.key});

  @override
  State<VirtualAccountScreen> createState() => _VirtualAccountScreenState();
}

class _VirtualAccountScreenState extends State<VirtualAccountScreen> {
  final TextEditingController _otpController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showChargeWarningDialog();
    });
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.primaryLightScaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Virtual Account Setup',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: CustomColor.primaryDarkColor,
        elevation: 0,
      ),
      body: Consumer<VirtualAccountProvider>(
        builder: (context, provider, child) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: _buildBody(context, provider),
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, VirtualAccountProvider provider) {
    switch (provider.state) {
      case VirtualAccountState.initial:
      case VirtualAccountState.loading:
        return _buildLoadingWidget();
      case VirtualAccountState.needsDateOfBirth:
        return _buildDateOfBirthWidget(context, provider);
      case VirtualAccountState.needsKycVerification:
        return _buildKycVerificationWidget();
      case VirtualAccountState.success:
        return _buildSuccessWidget(provider);
      case VirtualAccountState.error:
        return _buildErrorWidget(provider);
    }
  }

  Widget _buildLoadingWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor:
                AlwaysStoppedAnimation<Color>(CustomColor.primaryDarkColor),
          ),
          const SizedBox(height: 16),
          const Text(
            'Setting up your virtual account...',
            style: TextStyle(
              color: CustomColor.primaryLightTextColor,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateOfBirthWidget(
      BuildContext context, VirtualAccountProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Select Your Date of Birth',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: CustomColor.primaryLightTextColor,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Please select your date of birth to continue with virtual account setup.',
          style: TextStyle(
            fontSize: 16,
            color: CustomColor.primaryTextColor,
          ),
        ),
        const SizedBox(height: 32),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: CustomColor.whiteColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              Icon(
                Icons.calendar_today,
                size: 48,
                color: CustomColor.primaryDarkColor,
              ),
              const SizedBox(height: 16),
              Text(
                provider.selectedDateOfBirth != null
                    ? '${provider.selectedDateOfBirth!.day}/${provider.selectedDateOfBirth!.month}/${provider.selectedDateOfBirth!.year}'
                    : 'No date selected',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: CustomColor.primaryLightTextColor,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => _selectDate(context, provider),
                style: ElevatedButton.styleFrom(
                  backgroundColor: CustomColor.primaryDarkColor,
                  foregroundColor: CustomColor.whiteColor,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Select Date'),
              ),
            ],
          ),
        ),
        // Show OTP field if needed (when coming from KYC verification flow)
        if (provider.initiateResponse?.statusCode == 400) ...[
          const SizedBox(height: 24),
          const Text(
            'Enter OTP',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: CustomColor.primaryLightTextColor,
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: _otpController,
            keyboardType: TextInputType.number,
            maxLength: 6,
            onChanged: (value) => provider.setOtpCode(value),
            decoration: InputDecoration(
              hintText: 'Enter 6-digit OTP',
              filled: true,
              fillColor: CustomColor.whiteColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide:
                    const BorderSide(color: CustomColor.cardLightTextColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: CustomColor.primaryDarkColor),
              ),
            ),
          ),
        ],
        const Spacer(),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: provider.selectedDateOfBirth != null
                ? () => provider.createVirtualAccount()
                : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: CustomColor.primaryDarkColor,
              foregroundColor: CustomColor.whiteColor,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Continue',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildKycVerificationWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.security,
            size: 64,
            color: CustomColor.yellowColor,
          ),
          const SizedBox(height: 24),
          const Text(
            'KYC Verification Required',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: CustomColor.primaryLightTextColor,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          const Text(
            'You must update your BVN or NIN in your KYC data before proceeding.',
            style: TextStyle(
              fontSize: 16,
              color: CustomColor.primaryTextColor,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => UpdateKycScreen()));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: CustomColor.primaryDarkColor,
              foregroundColor: CustomColor.whiteColor,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Verify KYC'),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessWidget(VirtualAccountProvider provider) {
    final accountDetails = provider.virtualAccountResponse?.accountDetails;

    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: CustomColor.greenColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: CustomColor.greenColor),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.check_circle,
                  size: 64,
                  color: CustomColor.greenColor,
                ),
                SizedBox(height: 16),
                Text(
                  'Virtual Account Created Successfully!',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: CustomColor.greenColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          if (accountDetails != null) ...[
            _buildAccountCard(
              'FCMB Wallet',
              [
                'Account Number: ${accountDetails.fcmbWallet.accountNumber}',
                'Wallet Tier: ${accountDetails.fcmbWallet.walletTier}',
                'Balance: ₦${accountDetails.fcmbWallet.balance.toStringAsFixed(2)}',
              ],
            ),
            const SizedBox(height: 16),
            _buildAccountCard(
              'Safe Haven Virtual Account',
              [
                'Account Name: ${accountDetails.safeHavenVirtualAccount.accountName}',
                'Account Number: ${accountDetails.safeHavenVirtualAccount.accountNumber}',
                'Account Type: ${accountDetails.safeHavenVirtualAccount.accountType}',
                'Balance: ${accountDetails.safeHavenVirtualAccount.currency} ${accountDetails.safeHavenVirtualAccount.availableBalance.toStringAsFixed(2)}',
                'Provider: ${accountDetails.safeHavenVirtualAccount.provider}',
              ],
            ),
          ],
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: CustomColor.primaryDarkColor,
                foregroundColor: CustomColor.whiteColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Done',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountCard(String title, List<String> details) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CustomColor.whiteColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: CustomColor.primaryLightTextColor,
            ),
          ),
          const SizedBox(height: 12),
          ...details.map((detail) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  detail,
                  style: const TextStyle(
                    fontSize: 14,
                    color: CustomColor.primaryTextColor,
                  ),
                ),
              )),
        ],
      ),
    );
  }

  Widget _buildErrorWidget(VirtualAccountProvider provider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            size: 64,
            color: CustomColor.redColor,
          ),
          const SizedBox(height: 24),
          const Text(
            'Something went wrong',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: CustomColor.redColor,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            provider.errorMessage ?? 'An unknown error occurred',
            style: const TextStyle(
              fontSize: 16,
              color: CustomColor.primaryTextColor,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () => provider.initiateVirtualAccountCreation(),
            style: ElevatedButton.styleFrom(
              backgroundColor: CustomColor.primaryDarkColor,
              foregroundColor: CustomColor.whiteColor,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Try Again'),
          ),
        ],
      ),
    );
  }

  void _showChargeWarningDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: CustomColor.whiteColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Row(
            children: [
              Icon(
                Icons.warning_amber_rounded,
                color: CustomColor.yellowColor,
                size: 28,
              ),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Virtual Account Charges',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: CustomColor.primaryLightTextColor,
                  ),
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Please note that creating a virtual account will incur charges. By proceeding, you agree to the following:',
                style: TextStyle(
                  fontSize: 16,
                  color: CustomColor.primaryTextColor,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: CustomColor.primaryBGLightColor,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: CustomColor.cardLightTextColor,
                  ),
                ),
                child: Column(
                  children: [
                    _buildChargeItem('• Account creation fee will be deducted'),
                    _buildChargeItem('• Maintenance charges may apply'),
                    _buildChargeItem('• Transaction fees as per terms'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Do you want to proceed with creating your virtual account?',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: CustomColor.primaryLightTextColor,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop(); // Go back to previous screen
              },
              style: TextButton.styleFrom(
                foregroundColor: CustomColor.primaryTextColor,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              child: const Text(
                'Cancel',
                style: TextStyle(fontSize: 16),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                context
                    .read<VirtualAccountProvider>()
                    .initiateVirtualAccountCreation();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: CustomColor.primaryDarkColor,
                foregroundColor: CustomColor.whiteColor,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Proceed',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildChargeItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 14,
            color: CustomColor.primaryTextColor,
            height: 1.3,
          ),
        ),
      ),
    );
  }

  Future<void> _selectDate(
      BuildContext context, VirtualAccountProvider provider) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: provider.selectedDateOfBirth ??
          DateTime.now().subtract(const Duration(days: 6570)), // 18 years ago
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: CustomColor.primaryDarkColor,
              onPrimary: CustomColor.whiteColor,
              surface: CustomColor.whiteColor,
              onSurface: CustomColor.primaryLightTextColor,
            ),
            dialogBackgroundColor: CustomColor.whiteColor,
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      provider.setDateOfBirth(picked);
    }
  }
}
