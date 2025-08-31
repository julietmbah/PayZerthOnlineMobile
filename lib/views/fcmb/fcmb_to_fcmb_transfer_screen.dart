import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/userProviders/fcmbProvider.dart';

class FCMBToFCMBTransferScreen extends StatefulWidget {
  const FCMBToFCMBTransferScreen({Key? key}) : super(key: key);

  @override
  _FCMBToFCMBTransferScreenState createState() => _FCMBToFCMBTransferScreenState();
}

class _FCMBToFCMBTransferScreenState extends State<FCMBToFCMBTransferScreen> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _accountController = TextEditingController();
  final TextEditingController _remarkController = TextEditingController();
  final TextEditingController _pinController = TextEditingController();
  bool _isLoading = false;
  bool _showPinInput = false;

  @override
  void dispose() {
    _amountController.dispose();
    _accountController.dispose();
    _remarkController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  Color _getBackgroundColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF1A1B23)
        : const Color(0xFFF5F7FA);
  }

  Color _getCardColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF2A2D3A)
        : Colors.white;
  }

  Color _getTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : const Color(0xFF1A1B23);
  }

  Color _getSecondaryTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.white.withOpacity(0.6)
        : const Color(0xFF6B7280);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _getBackgroundColor(context),
      appBar: AppBar(
        backgroundColor: _getBackgroundColor(context),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: _getTextColor(context)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'FCMB to FCMB Transfer',
          style: TextStyle(
            color: _getTextColor(context),
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildBankCard(),
            const SizedBox(height: 24),
            _buildFormFields(),
            const SizedBox(height: 32),
            _buildTransferButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildBankCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF00D4B4), Color(0xFF007A6B)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.account_balance,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'FCMB Bank',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'First City Monument Bank',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormFields() {
    return Column(
      children: [
        _buildTextField(
          controller: _accountController,
          label: 'FCMB Account Number',
          hint: 'Enter 10-digit account number',
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _amountController,
          label: 'Amount',
          hint: 'Enter amount',
          keyboardType: TextInputType.number,
          prefix: '₦ ',
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _remarkController,
          label: 'Remark (Optional)',
          hint: 'Enter transfer description',
        ),
        const SizedBox(height: 16),
        if (_showPinInput) _buildPinSection(),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    TextInputType? keyboardType,
    String? prefix,
    bool obscureText = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: _getTextColor(context),
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          style: TextStyle(color: _getTextColor(context)),
          decoration: InputDecoration(
            hintText: hint,
            prefixText: prefix,
            hintStyle: TextStyle(color: _getSecondaryTextColor(context)),
            filled: true,
            fillColor: _getCardColor(context),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: const Color(0xFF00D4B4).withOpacity(0.2),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: const Color(0xFF00D4B4).withOpacity(0.2),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xFF00D4B4),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTransferButton() {
    bool canTransfer = _accountController.text.length == 10 &&
        _amountController.text.isNotEmpty &&
        (!_showPinInput || _pinController.text.length == 4);

    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: canTransfer
            ? const LinearGradient(
                colors: [Color(0xFF00D4B4), Color(0xFF007A6B)],
              )
            : null,
        color: canTransfer ? null : _getSecondaryTextColor(context),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: canTransfer && !_isLoading ? _handleTransfer : null,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            alignment: Alignment.center,
            child: _isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    _showPinInput ? 'Complete Transfer' : 'Continue',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleTransfer() async {
    if (!_showPinInput) {
      setState(() {
        _showPinInput = true;
      });
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await context.read<AccountProvider>().transferToFCMBAccount(
        amount: _amountController.text,
        remark: _remarkController.text.isEmpty ? 'FCMB Transfer' : _remarkController.text,
        walletAccount: _accountController.text,
        pin: _pinController.text,
      );

      _showSuccessDialog();
    } catch (e) {
      _showErrorDialog('Transfer failed: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Widget _buildPinSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _getCardColor(context),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF00D4B4).withOpacity(0.3),
        ),
        boxShadow: Theme.of(context).brightness == Brightness.light
            ? [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.security,
                color: const Color(0xFF00D4B4),
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Enter Transaction PIN',
                style: TextStyle(
                  color: _getTextColor(context),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(4, (index) {
              return Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: _getBackgroundColor(context),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _pinController.text.length > index
                        ? const Color(0xFF00D4B4)
                        : const Color(0xFF00D4B4).withOpacity(0.2),
                  ),
                ),
                child: Center(
                  child: _pinController.text.length > index
                      ? Container(
                          width: 12,
                          height: 12,
                          decoration: const BoxDecoration(
                            color: Color(0xFF00D4B4),
                            shape: BoxShape.circle,
                          ),
                        )
                      : null,
                ),
              );
            }),
          ),
          const SizedBox(height: 16),
          _buildPinKeypad(),
        ],
      ),
    );
  }

  Widget _buildPinKeypad() {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 3,
      childAspectRatio: 1.5,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        for (int i = 1; i <= 9; i++) _buildPinKey(i.toString()),
        _buildPinKey(''),
        _buildPinKey('0'),
        _buildPinKey('⌫', isBackspace: true),
      ],
    );
  }

  Widget _buildPinKey(String value, {bool isBackspace = false}) {
    return GestureDetector(
      onTap: () {
        if (value.isEmpty) return;
        
        if (isBackspace) {
          if (_pinController.text.isNotEmpty) {
            _pinController.text = _pinController.text.substring(0, _pinController.text.length - 1);
          }
        } else {
          if (_pinController.text.length < 4) {
            _pinController.text += value;
          }
        }
        setState(() {});
      },
      child: Container(
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: value.isEmpty ? Colors.transparent : _getBackgroundColor(context),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            value,
            style: TextStyle(
              color: _getTextColor(context),
              fontSize: 24,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor: _getCardColor(context),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 32,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Transfer Successful!',
                style: TextStyle(
                  color: _getTextColor(context),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '₦${_amountController.text} has been sent to ${_accountController.text}',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _getSecondaryTextColor(context),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00D4B4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    'Done',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _getCardColor(context),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          'Error',
          style: TextStyle(color: _getTextColor(context)),
        ),
        content: Text(
          message,
          style: TextStyle(color: _getSecondaryTextColor(context)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(
              'OK',
              style: TextStyle(color: Color(0xFF00D4B4)),
            ),
          ),
        ],
      ),
    );
  }
}