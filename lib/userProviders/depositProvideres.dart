import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';

class DepositProvider with ChangeNotifier {
  bool _isLoading = false;
  String? _error;
  Map<String, dynamic>? _accountDetails;
  
  bool get isLoading => _isLoading;
  String? get error => _error;
  Map<String, dynamic>? get accountDetails => _accountDetails;
  
  // Dummy response for now
  final Map<String, dynamic> _dummyResponse = {
    "message": "Static account creation failed",
    "wallet": {
      "status": "SUCCESS",
      "data": {
        "noOfSuccessfulVirtualAccountCreation": 1,
        "noOfFailedVirtualAccountCreation": 0,
        "failedVirtualAccounts": null,
        "successfulVirtualAccounts": [
          {
            "payload": {
              "clientId": "3625",
              "firstName": "adeee",
              "lastName": "lastName",
              "phoneNumber": "08012345878",
              "emailAddress": "1234@gmail.com"
            },
            "virtualAccountNumber": "7000035402",
            "virtualAccountName": "adeee lastName"
          }
        ]
      },
      "message": "success"
    }
  };
  
  Future<void> createStaticAccount() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      // For now, use dummy response
      await Future.delayed(Duration(seconds: 2)); // Simulate API call
      _accountDetails = _dummyResponse;
      
      // Uncomment this when API is fixed
      /*
      final response = await http.post(
        Uri.parse('{{BASE_URL}}api/create-static-account'),
        headers: {
          'Content-Type': 'application/json',
          // Add your auth headers here
        },
      );
      
      if (response.statusCode == 200) {
        _accountDetails = json.decode(response.body);
      } else {
        _error = 'Failed to create account';
      }
      */
      
    } catch (e) {
      _error = 'Network error occurred';
    } finally {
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
