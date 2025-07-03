
// crypto_deposit_provider.dart
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/backend/services/api_endpoint.dart';
class CryptoDepositProvider with ChangeNotifier {
  static const String baseUrl = "${ApiEndpoint.baseUrl}/user";
  String? get _bearerToken {
    // Replace this with your actual token retrieval method
    // For example: return LocalStorages.getToken();
    return LocalStorages
        .getToken()!; // You'll need to implement this based on your auth system
  }

  List<CryptoCurrency> _currencies = [];
  bool _isLoading = false;
  String _error = '';
  MinimumAmountData? _minimumAmount;

  List<CryptoCurrency> get currencies => _currencies;
  bool get isLoading => _isLoading;
  String get error => _error;
  MinimumAmountData? get minimumAmount => _minimumAmount;

  // Pseudo response for currencies (replace with actual API call)
  Future<void> fetchCryptoCurrencies() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      // Simulate API delay
      // await Future.delayed(Duration(seconds: 1));

      // Pseudo response - replace with actual API call when backend is ready
      // _currencies = [
      //   CryptoCurrency(id: 'btc', name: 'Bitcoin', symbol: 'BTC', icon: '₿'),
      //   CryptoCurrency(id: 'eth', name: 'Ethereum', symbol: 'ETH', icon: 'Ξ'),
      //   CryptoCurrency(id: 'usdt', name: 'Tether', symbol: 'USDT', icon: '₮'),
      //   CryptoCurrency(id: 'bnb', name: 'Binance Coin', symbol: 'BNB', icon: 'BNB'),
      //   CryptoCurrency(id: 'okb', name: 'OKB', symbol: 'OKB', icon: 'OKB'),
      //   CryptoCurrency(id: 'ada', name: 'Cardano', symbol: 'ADA', icon: 'ADA'),
      //   CryptoCurrency(id: 'sol', name: 'Solana', symbol: 'SOL', icon: 'SOL'),
      //   CryptoCurrency(id: 'dot', name: 'Polkadot', symbol: 'DOT', icon: 'DOT'),
      // ];

      final response = await http.get(
        Uri.parse(ApiEndpoint.getCureencies),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );
log("this is the currencies statsucode ${response.statusCode}");
log("this is the currencies statsucode ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _currencies = (data['data'] as List)
            .map((currency) => CryptoCurrency.fromJson(currency))
            .toList();
      } else {
        _error = 'Failed to fetch currencies';
      }
    } catch (e) {
      _error = 'Network error: $e';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchMinimumAmount(String currencyTo) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse(
            '$baseUrl/crypto/get-minimum-amount?currency_from=ngn&currency_to=$currencyTo'),
        headers: {
          'Authorization': 'Bearer $token', // Add your token here
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _minimumAmount = MinimumAmountData.fromJson(data['data']);
      } else {
        _error = 'Failed to fetch minimum amount';
      }
    } catch (e) {
      _error = 'Network error: $e';
    }

    _isLoading = false;
    notifyListeners();
  }

  // Updated submitDeposit method to return checkout URL
  Future<String?> submitDeposit({
    required String walletCurrency,
    required String assets,
    required double amount,
  }) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/crypto/deposit'),
        headers: {
          'Authorization': 'Bearer $token', // Add your token here
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'wallet_currency': walletCurrency,
          'asset': assets,
          'amount': amount,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _isLoading = false;
        notifyListeners();

        // Return the checkout URL from the response
        return data['checkout_url'] as String?;
      } else {
        _error = 'Failed to submit deposit: ${response.body}';
        _isLoading = false;
        notifyListeners();
        return null;
      }
    } catch (e) {
      _error = 'Network error: $e';
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }

  void clearError() {
    _error = '';
    notifyListeners();
  }

  // Add your token here
  String get token => _bearerToken!;
}

// Models
class CryptoCurrency {
  final String id;
  final String name;
  final String symbol;
  final String image;

  CryptoCurrency({
    required this.id,
    required this.name,
    required this.symbol,
    required this.image,
  });

  factory CryptoCurrency.fromJson(Map<String, dynamic> json) {
    return CryptoCurrency(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      symbol: json['symbol'] ?? '',
      image: json['image'] ?? '',
    );
  }
}

class MinimumAmountData {
  final String currencyFrom;
  final String currencyTo;
  final double minAmount;
  final double fiatEquivalent;
  final double ngnConversion;

  MinimumAmountData({
    required this.currencyFrom,
    required this.currencyTo,
    required this.minAmount,
    required this.fiatEquivalent,
    required this.ngnConversion,
  });

  factory MinimumAmountData.fromJson(Map<String, dynamic> json) {
    return MinimumAmountData(
      currencyFrom: json['currency_from'] ?? '',
      currencyTo: json['currency_to'] ?? '',
      minAmount: (json['min_amount'] ?? 0).toDouble(),
      fiatEquivalent: (json['fiat_equivalent'] ?? 0).toDouble(),
      ngnConversion: (json['ngnConversion'] ?? 0).toDouble(),
    );
  }
}
