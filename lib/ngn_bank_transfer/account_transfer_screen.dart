import 'package:flutter/material.dart';
import 'package:qrpay/agentlib/widgets/appbar/appbar_widget.dart';
import 'package:qrpay/ngn_bank_transfer/send_screen.dart';

class AccountTransferScreen extends StatefulWidget {
  AccountTransferScreen({Key? key}) : super(key: key);

  @override
  State<AccountTransferScreen> createState() => _AccountTransferScreenState();
}

class _AccountTransferScreenState extends State<AccountTransferScreen> {
  final TextEditingController _accountController = TextEditingController();
  bool _showBanks = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        text: "",
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Account transfer',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: Color(0xFF006E50),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Enter the receivers details to make instant transfer",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _accountController,
              onChanged: (value) {
                setState(() {
                  _showBanks = value.isNotEmpty;
                });
              },
              decoration: InputDecoration(
                hintText: "Account No",
                hintStyle: const TextStyle(color: Colors.grey),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.green),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.green, width: 2),
                ),
              ),
            ),
            if (_showBanks) ...[
              const SizedBox(height: 24),
              const Text(
                "Banks",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView(
                  children: [
                    _buildBankItem("Guaranty Trust Bank Plc",
                        "lib/anew/download.png", context),
                    _buildBankItem(
                        "Access Bank Plc", "assets/access_logo.png", context),
                    _buildBankItem("Opay Digital Services",
                        "assets/opay_logo.png", context),
                    _buildBankItem("First Bank Of Nigeria Plc",
                        "assets/firstbank_logo.png", context),
                    _buildBankItem(
                        "Zenith Bank Plc", "assets/zenith_logo.png", context),
                    _buildBankItem(
                        "Find more banks", "assets/bank_logo.png", context),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBankItem(
      String bankName, String logoPath, BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.white,
        backgroundImage: AssetImage(logoPath),
      ),
      title: Text(
        bankName,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, color: Colors.black45),
      onTap: () {
        // Handle bank selection
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return SendMoneyScreen(); // Replace with actual screen
        }));
      },
    );
  }
}
