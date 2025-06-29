import 'package:flutter/material.dart';

class RecipientBankScreen extends StatefulWidget {
  const RecipientBankScreen({super.key});

  @override
  _RecipientBankScreenState createState() => _RecipientBankScreenState();
}

class _RecipientBankScreenState extends State<RecipientBankScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<Map<String, String>> banks = [
    {'name': 'Guaranty Trust Bank Plc', 'logo': 'assets/gtbank_logo.png'},
    {'name': 'Access Bank Plc', 'logo': 'assets/access_bank_logo.png'},
    {'name': 'Opay Digital Services', 'logo': 'assets/opay_logo.png'},
    {'name': 'First Bank Of Nigeria Plc', 'logo': 'assets/first_bank_logo.png'},
  ];
  
  List<Map<String, String>> _filteredBanks = [];

  @override
  void initState() {
    super.initState();
    _filteredBanks = banks; // Initialize with the full list
    _searchController.addListener(_filterBanks);
  }

  void _filterBanks() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredBanks = banks.where((bank) {
        return bank['name']!.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Recipient’s bank",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green[800],
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Enter the receiver’s bank to be sure that you are sending money to the right one.",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                labelText: 'Name of the bank',
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.green),
                ),
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "Banks",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _filteredBanks.isNotEmpty
                  ? ListView.builder(
                      itemCount: _filteredBanks.length,
                      itemBuilder: (context, index) {
                        final bank = _filteredBanks[index];
                        return ListTile(
                          leading: Image.asset(
                            bank['logo']!,
                            width: 40,
                            height: 40,
                          ),
                          title: Text(bank['name']!),
                          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                          onTap: () {
                            // Handle tap
                          },
                        );
                      },
                    )
                  : const Center(
                      child: Text(
                        'No banks found.',
                        style: TextStyle(fontSize: 16, color: Colors.black54),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
