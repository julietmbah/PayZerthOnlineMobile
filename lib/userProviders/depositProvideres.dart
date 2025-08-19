import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/backend/services/api_endpoint.dart';
class DepositProvider with ChangeNotifier {
  bool _isLoading = false;
  String? _error;
  Map<String, dynamic>? _accountDetails;
  
  bool get isLoading => _isLoading;
  String? get error => _error;
  Map<String, dynamic>? get accountDetails => _accountDetails;
  
 
  
  String? get _bearerToken {
    // Replace this with your actual token retrieval logic
    // return SharedPreferences or your auth service token
    return LocalStorages.getToken()!;
  }
  Future<void> createStaticAccount() async {
    print('Starting createStaticAccount method');
    print('Bearer Token: ${_bearerToken != null ? 'Present' : 'Missing'}');
    print('API Endpoint: ${ApiEndpoint.staticAccount}');
    
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      final url = '${ApiEndpoint.staticAccount}';
      print('Making request to: $url');
      
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_bearerToken',
        },
      );
      
      print('createStaticAccount response status: ${response.statusCode}');
      print('createStaticAccount response body: ${response.body}');
      
      if (response.statusCode == 200) {
        // Clean the response body - remove phone number prefix if present
        String cleanResponseBody = response.body;
        
        // Find the first '{' character which indicates the start of JSON
        int jsonStartIndex = cleanResponseBody.indexOf('{');
        if (jsonStartIndex > 0) {
          cleanResponseBody = cleanResponseBody.substring(jsonStartIndex);
          print('Cleaned response body: $cleanResponseBody');
        }
        
        final responseData = json.decode(cleanResponseBody);
        print('Parsed response data: $responseData');
        _accountDetails = responseData;
        print('Account details set successfully');
      } else {
        print('Request failed with status ${response.statusCode}');
        final errorBody = response.body;
        print('Error response body: $errorBody');
        
        try {
          final errorData = json.decode(errorBody);
          _error = errorData['message'] ?? 'Failed to create account';
          print('Parsed error message: $_error');
        } catch (parseError) {
          print('Failed to parse error response: $parseError');
          _error = 'Failed to create account: ${response.statusCode}';
        }
      }
    } catch (e, stackTrace) {
      print('Exception in createStaticAccount: $e');
      print('Stack trace: $stackTrace');
      _error = 'Network error occurred: $e';
    } finally {
      print('createStaticAccount completed. Loading: false, Error: $_error');
      _isLoading = false;
      notifyListeners();
    }
  }
  
  void clearError() {
    _error = null;
    notifyListeners();
  }
  
  void reset() {
    _accountDetails = null;
    _error = null;
    _isLoading = false;
    notifyListeners();
  }
}
