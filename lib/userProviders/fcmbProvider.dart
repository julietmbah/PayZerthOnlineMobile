import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:qrpay/agentlib/backend/services/api_endpoint.dart';
import 'package:qrpay/backend/local_storage/local_storage.dart';

// Provider

class AccountProvider extends ChangeNotifier {
  static const String BASE_URL =
      ApiEndpoint.mainDomain; // Replace with actual base URL

  List<AccountDetails> _accounts = [];
  AccountDetails? _currentAccount;
  WalletBalance? _currentBalance;
  List<Transaction> _transactions = [];
  bool _isLoading = false;
  String? _error;

  List<AccountDetails> get accounts => _accounts;
  AccountDetails? get currentAccount => _currentAccount;
  WalletBalance? get currentBalance => _currentBalance;
  List<Transaction> get transactions => _transactions;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void setError(String? error) {
    _error = error;
    notifyListeners();
  }

  String? get _bearerToken {
    // Replace this with your actual token retrieval logic
    // return SharedPreferences or your auth service token
    return LocalStorages.getToken()!;
  }

  Future<void> fetchAccountDetails() async {
    setLoading(true);
    setError(null);

    try {
      final response = await http.get(
        Uri.parse('${BASE_URL}/api/account-details'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',
        },
      );
      log("this is the response of account details ${response.body}");
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _currentAccount = AccountDetails.fromJson(data);
        if (!_accounts.any((acc) => acc.account == _currentAccount!.account)) {
          _accounts.add(_currentAccount!);
        }
        await fetchWalletBalance();
      } else {
        print("this is the response of account details ${response.body}");
        setError('Failed to fetch account details');
      }
    } catch (e, stac) {
      print("this is the rrror  from the account details $e $stac");
      setError('Network error: ${e.toString()}');
    }

    setLoading(false);
  }

  Future<void> fetchWalletBalance() async {
    try {
      final response = await http.get(
        Uri.parse('${BASE_URL}/api/wallet-balance'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is List && data.isNotEmpty) {
          _currentBalance = WalletBalance.fromJson(data[0]['data']);
        }
      }
    } catch (e) {
      print('Error fetching wallet balance: $e');
    }
    notifyListeners();
  }

  Future<void> createAccount(String dob, BuildContext context) async {
    setLoading(true);
    setError(null);

    try {
      final response = await http.post(
        Uri.parse('${BASE_URL}/api/create-fcmb-wallet'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',
        },
        body: json.encode({'dob': dob}),
      );
      log("this is the response ${response.body}");
      if (response.statusCode == 200) {
        await fetchAccountDetails();
      } else {
        final resp = json.decode(response.body);
        log("this is the errrro ${resp["message"]}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to create account: ${resp["message"]}'),
            duration:
                Duration(seconds: 5), // Optional: Auto-dismiss after 3 sec
          ),
        );
        setError('Failed to create account');
      }
    } catch (e) {
      setError('Network error: ${e.toString()}');
    }

    setLoading(false);
  }

  Future<void> fetchTransactionHistory(
      String account, String startDate, String endDate) async {
    setLoading(true);
    setError(null);

    try {
      final response = await http.post(
        Uri.parse('${BASE_URL}/api/wallet-history'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',
        },
        body: json.encode({
          'account': account,
          'start_date': startDate,
          'end_date': endDate,
        }),
      );
log("this is the response body ${response.body}");
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is List && data.isNotEmpty && data[0]['data'] is List) {
          _transactions = (data[0]['data'] as List)
              .map((item) => Transaction.fromJson(item))
              .toList();
        }
      } else {
              log("this isthe error else  from history ${response.body}");

        setError('Failed to fetch transaction history');
      }
    } catch (e) {
      log("this isthe error from history $e");
      setError('Network error: ${e.toString()}');
    }

    setLoading(false);
  }

  Future<void> fetchDetailedTransactionHistory({
    required String account,
    required String startDate,
    required String endDate,
    String? minimumAmount,
    String? maximumAmount,
  }) async {
    setLoading(true);
    setError(null);

    try {
      String url =
          '${BASE_URL}/api/wallet-transaction-history?account=$account&start_date=$startDate&end_date=$endDate';
      if (minimumAmount != null) url += '&minimum_amount=$minimumAmount';
      if (maximumAmount != null) url += '&maximum_amount=$maximumAmount';

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['data']['data'] is List) {
          _transactions = (data['data']['data'] as List)
              .map((item) => Transaction.fromJson(item))
              .toList();
        }
      } else {
        setError('Failed to fetch detailed transaction history');
      }
    } catch (e) {
      setError('Network error: ${e.toString()}');
    }

    setLoading(false);
  }

  void switchAccount(AccountDetails account) {
    _currentAccount = account;
    fetchWalletBalance();
    notifyListeners();
  }
}

// Models
class AccountDetails {
  final String status;
  final String account;
  final AccountData data;

  AccountDetails({
    required this.status,
    required this.account,
    required this.data,
  });

  factory AccountDetails.fromJson(Map<String, dynamic> json) {
    return AccountDetails(
      status: json['status'],
      account: json['account'],
      data: AccountData.fromJson(json['data']),
    );
  }
}

class AccountData {
  final int totalCredits;
  final int totalDebits;
  final String? accountType; // Made nullable
  final int debitCount;
  final int creditCount;
  final String account;

  AccountData({
    required this.totalCredits,
    required this.totalDebits,
    this.accountType, // Made optional
    required this.debitCount,
    required this.creditCount,
    required this.account,
  });

  factory AccountData.fromJson(Map<String, dynamic> json) {
    return AccountData(
      totalCredits: json['totalCredits'] ?? 0, // Safe null handling
      totalDebits: json['totalDebits'] ?? 0,
      accountType: json['accountType'] ?? "Tier 2", // Can be null
      debitCount: json['debitCount'] ?? 0,
      creditCount: json['creditCount'] ?? 0,
      account: json['account'] ?? '', // Provide default empty string
    );
  }
}

class WalletBalance {
  final String accountBalance;
  final String availableBalance;
  final String currency;

  WalletBalance({
    required this.accountBalance,
    required this.availableBalance,
    required this.currency,
  });

  factory WalletBalance.fromJson(Map<String, dynamic> json) {
    return WalletBalance(
      accountBalance: json['accountBalance'],
      availableBalance: json['availableBalance'],
      currency: json['currency'],
    );
  }
}

class Transaction {
  final String transactionType;
  final String accountNo;
  final String? nubanAccountNo;
  final String currency;
  final String amount;
  final String runningBalance;
  final String refNo;
  final String date;

  Transaction({
    required this.transactionType,
    required this.accountNo,
    this.nubanAccountNo,
    required this.currency,
    required this.amount,
    required this.runningBalance,
    required this.refNo,
    required this.date,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      transactionType: json['transactionType'],
      accountNo: json['accountNo'],
      nubanAccountNo: json['nubanAccountNo'],
      currency: json['currency'],
      amount: json['amount'],
      runningBalance: json['runningBalance'],
      refNo: json['refNo'],
      date: json['date'],
    );
  }
}
