// lib/services/api_service.dart
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:qrpay/backend/local_storage/local_storage.dart';
import 'package:qrpay/merchantlib/backend/services/api_endpoint.dart';
import 'package:qrpay/merchantlib/views/categories/initiateVirtualAcc/initiateVirtualAcc.dart';

class ApiService {
  static const String baseUrl =
      ApiEndpoint.baseUrl; // Replace with your actual BASE_URL

  String? _getBearerToken() {
    final token = LocalStorages.getToken();
    if (token == null || token.isEmpty) {
      print("Warning: No valid token found");
      return null;
    }
    return token;
  }

  static Future<InitiateCreateResponse> initiateCreate() async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/merchant/virtual-account/initiate-create'),
        headers: {
          'Content-Type': 'application/json',
          // Add your authentication headers here if needed
          'Authorization': 'Bearer ${LocalStorages.getToken()}',
        },
      );

      if (response.statusCode == 200 || response.statusCode == 400) {
        return InitiateCreateResponse.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to initiate create: ${response.body}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  static Future<VirtualAccountResponse> createVirtualAccount({
    required String dob,
    String? otp,
  }) async {
    try {
      final Map<String, dynamic> body = {'dob': dob};
      if (otp != null) {
        body['otp'] = otp;
      }

      final response = await http.post(
        Uri.parse('$baseUrl/merchant/virtual-account/create'),
        headers: {
          'Content-Type': 'application/json',
          // Add your authentication headers here if needed
          'Authorization': 'Bearer ${LocalStorages.getToken()}',
        },
        body: json.encode(body),
      );

      if (response.statusCode == 200) {
        return VirtualAccountResponse.fromJson(json.decode(response.body));
      } else {
        throw Exception(
            'Failed to create virtual account: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}

// lib/providers/virtual_account_provider.dart

enum VirtualAccountState {
  initial,
  loading,
  needsDateOfBirth,
  needsKycVerification,
  success,
  error,
}

class VirtualAccountProvider with ChangeNotifier {
  VirtualAccountState _state = VirtualAccountState.initial;
  String? _errorMessage;
  DateTime? _selectedDateOfBirth;
  String? _otpCode;
  InitiateCreateResponse? _initiateResponse;
  VirtualAccountResponse? _virtualAccountResponse;

  VirtualAccountState get state => _state;
  String? get errorMessage => _errorMessage;
  DateTime? get selectedDateOfBirth => _selectedDateOfBirth;
  String? get otpCode => _otpCode;
  InitiateCreateResponse? get initiateResponse => _initiateResponse;
  VirtualAccountResponse? get virtualAccountResponse => _virtualAccountResponse;

  void setDateOfBirth(DateTime date) {
    _selectedDateOfBirth = date;
    notifyListeners();
  }

  void setOtpCode(String otp) {
    _otpCode = otp;
    notifyListeners();
  }

  Future<void> initiateVirtualAccountCreation() async {
    _state = VirtualAccountState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _initiateResponse = await ApiService.initiateCreate();

      if (_initiateResponse!.statusCode == 400 &&
          _initiateResponse!.message
              .contains("You must update your BVN or NIN")) {
        _state = VirtualAccountState.needsKycVerification;
      } else if (_initiateResponse!.data != null) {
        _state = VirtualAccountState.needsDateOfBirth;
      } else {
        _state = VirtualAccountState.error;
        _errorMessage = _initiateResponse!.message;
      }
    } catch (e) {
      _state = VirtualAccountState.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  Future<void> createVirtualAccount() async {
    if (_selectedDateOfBirth == null) {
      _errorMessage = "Please select your date of birth";
      return;
    }

    _state = VirtualAccountState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final dobString =
          "${_selectedDateOfBirth!.year}-${_selectedDateOfBirth!.month.toString().padLeft(2, '0')}-${_selectedDateOfBirth!.day.toString().padLeft(2, '0')}";

      _virtualAccountResponse = await ApiService.createVirtualAccount(
        dob: dobString,
        otp: _otpCode,
      );

      _state = VirtualAccountState.success;
    } catch (e) {
      _state = VirtualAccountState.error;
      _errorMessage = e.toString();
    }

    notifyListeners();
  }

  void reset() {
    _state = VirtualAccountState.initial;
    _errorMessage = null;
    _selectedDateOfBirth = null;
    _otpCode = null;
    _initiateResponse = null;
    _virtualAccountResponse = null;
    notifyListeners();
  }
}
