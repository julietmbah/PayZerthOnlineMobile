import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'dart:convert';

import 'package:qrpay/backend/services/api_endpoint.dart';

class CryptoProvider with ChangeNotifier {
  // State variables
  bool _isLoading = false;
  String? _error;
  Map<String, dynamic>? _custodyAccount;
  Map<String, dynamic>? _balances;
  List<Map<String, dynamic>> _currencies = [];
  List<Map<String, dynamic>> _filteredCurrencies = [];
  String _searchQuery = '';

  // Getters
  bool get isLoading => _isLoading;
  String? get error => _error;
  Map<String, dynamic>? get custodyAccount => _custodyAccount;
  Map<String, dynamic>? get balances => _balances;
  List<Map<String, dynamic>> get currencies => _filteredCurrencies;
  String get searchQuery => _searchQuery;

  final String baseUrl = ApiEndpoint.baseUrl;

  // Initialize crypto account
  Future<void> initializeCryptoAccount(
      String token, BuildContext context) async {
    _setLoading(true);
    _clearError();

    try {
      // Step 1: Create/Check custody account
      await _createCustodyAccount(token);

      // Step 2: Get balances
      await _getBalances(token);

      // Step 3: Get currencies
      await _getCurrencies(token);

      // Step 4: Merge balances with currencies and sort
      _processCurrenciesWithBalances();
    } catch (e) {
      _setError('Failed to initialize crypto account: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

// Internal transfer method
  Future<Map<String, dynamic>?> performInternalTransfer({
    required String token,
    required String currency,
    required String amount,
    required String toSubPartnerId,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final response = await http.post(
        Uri.parse('${baseUrl}/user/crypto/internal-transfer'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'currency': currency,
          'amount': amount,
          'to_sub_partner_id': toSubPartnerId,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data;
      } else {
        throw Exception('Transfer failed: ${response.statusCode}');
      }
    } catch (e) {
      _setError('Transfer error: ${e.toString()}');
      return null;
    } finally {
      _setLoading(false);
    }
  }

// Get currency by symbol (helper method)
  Map<String, dynamic>? getCurrencyBySymbol(String symbol) {
    try {
      return _currencies.firstWhere(
        (currency) =>
            currency['symbol'].toString().toLowerCase() == symbol.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }

// Get balance for specific currency
  double getCurrencyBalance(String symbol) {
    if (_balances == null || _balances!['balances'] == null) return 0.0;

    try {
      Map<String, dynamic> balanceData = _balances!['balances'];
      String symbolLower = symbol.toLowerCase();

      if (balanceData.containsKey(symbolLower)) {
        return (balanceData[symbolLower]['amount'] ?? 0.0).toDouble();
      }
      return 0.0;
    } catch (e) {
      return 0.0;
    }
  }

  // Create custody account
  Future<void> _createCustodyAccount(String token) async {
    try {
      final response = await http.get(
        Uri.parse(ApiEndpoint.createCustody),
        headers: {
          'Authorization': 'Bearer ${LocalStorages.getToken()!}',
          'Content-Type': 'application/json',
        },
      );
      print("this is the body ${response.body}");
      if (response.statusCode == 200||response.statusCode ==409) {
        final data = json.decode(response.body);
        _custodyAccount = data['data'];
        notifyListeners();
      } else {
        throw Exception('Failed to create custody account');
      }
    } catch (e) {
      throw Exception('Custody account error: ${e.toString()}');
    }
  }
Future<void> _getBalances(String token) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiEndpoint.getBalance}'),
        headers: {
          'Authorization': 'Bearer ${LocalStorages.getToken()!}',
          'Content-Type': 'application/json',
        },
      );
      print("this is the body ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        // Update this line to match the actual API response structure
        _balances = data; // Store the entire response
        notifyListeners();
      } else {
        throw Exception('Failed to get balances');
      }
    } catch (e) {
      throw Exception('Balance error: ${e.toString()}');
    }
  }
  // Get currencies
  Future<void> _getCurrencies(String token) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiEndpoint.getCureencies}'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _currencies = List<Map<String, dynamic>>.from(data['data']);
        notifyListeners();
      } else {
        throw Exception('Failed to get currencies');
      }
    } catch (e) {
      throw Exception('Currencies error: ${e.toString()}');
    }
  }
void _processCurrenciesWithBalances() {
    Map<String, dynamic> balanceData = {};

    if (_balances != null && _balances!['balances'] != null) {
      try {
        balanceData =
            _balances!['balances']; // Direct access, no JSON decode needed
      } catch (e) {
        print('Error parsing balance data: $e');
      }
    }

    // Add balance information to currencies
    List<Map<String, dynamic>> processedCurrencies = [];

    for (var currency in _currencies) {
      String symbol = currency['symbol'].toString().toLowerCase();
      Map<String, dynamic> currencyWithBalance = Map.from(currency);

      // Add balance information
      if (balanceData.containsKey(symbol)) {
        currencyWithBalance['amount'] = balanceData[symbol]['amount'] ?? 0.0;
        currencyWithBalance['pendingAmount'] =
            balanceData[symbol]['pendingAmount'] ?? 0.0;
        currencyWithBalance['balanceTime'] = balanceData[symbol]['balanceTime'];
      } else {
        currencyWithBalance['amount'] = 0.0;
        currencyWithBalance['pendingAmount'] = 0.0;
        currencyWithBalance['balanceTime'] = null;
      }

      processedCurrencies.add(currencyWithBalance);
    }

    // Sort by amount (highest first)
    processedCurrencies.sort((a, b) {
      double amountA = (a['amount'] ?? 0.0).toDouble();
      double amountB = (b['amount'] ?? 0.0).toDouble();
      return amountB.compareTo(amountA);
    });

    _currencies = processedCurrencies;
    _applySearchFilter();
  }

  // Search functionality
  void updateSearchQuery(String query) {
    _searchQuery = query;
    _applySearchFilter();
  }

  void _applySearchFilter() {
    if (_searchQuery.isEmpty) {
      _filteredCurrencies = List.from(_currencies);
    } else {
      _filteredCurrencies = _currencies.where((currency) {
        final name = currency['name'].toString().toLowerCase();
        final symbol = currency['symbol'].toString().toLowerCase();
        final query = _searchQuery.toLowerCase();
        return name.contains(query) || symbol.contains(query);
      }).toList();
    }
    notifyListeners();
  }

  // Get formatted balance for wallet display
  
String getFormattedBalance() {
    if (_balances == null || _balances!['balances'] == null) return '\$0.00';

    try {
      Map<String, dynamic> balanceData = _balances!['balances'];
      double totalBalance = 0.0;

      balanceData.forEach((key, value) {
        if (value['amount'] != null) {
          totalBalance += value['amount'].toDouble();
        }
      });

      return '\$${totalBalance.toStringAsFixed(2)}';
    } catch (e) {
      return '\$0.00';
    }
  }


  // Get user display name
  String getUserDisplayName() {
    if (_custodyAccount == null) return 'User';
    return _custodyAccount!['username'] ?? 'User';
  }

  // Get user ID
  String getUserId() {
    if (_custodyAccount == null) return 'Loading...';
    return _custodyAccount!['sub_partner_id']?.toString() ?? 'N/A';
  }

  // Helper methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }

  // Refresh data
  Future<void> refreshData(String token) async {
    await initializeCryptoAccount(token, null as BuildContext);
  }

  // Add this method to your CryptoProvider class
  Future<String?> fundAccount({
    required String token,
    required String currency,
    required String amount,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final response = await http.post(
        Uri.parse('${baseUrl}/user/crypto/fund-account'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'currency': currency,
          'amount': amount,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['checkout_url']; // Return the checkout URL
      } else {
        throw Exception('Fund account failed: ${response.statusCode}');
      }
    } catch (e) {
      _setError('Fund account error: ${e.toString()}');
      return null;
    } finally {
      _setLoading(false);
    }
  }
}
