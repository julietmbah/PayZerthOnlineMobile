// // Add this method to your AccountProvider class

// import 'dart:convert';
// import 'dart:developer';

// Future<Map<String, dynamic>> transferZerthPayToWallet({
//   required String amount,
// }) async {
//   log("Starting transferZerthPayToWallet method");
//   log("Amount: $amount");
//   log("Bearer Token: ${_bearerToken != null ? 'Present' : 'Missing'}");
  
//   try {
//     final url = '$BASE_URL/api/user/wallet/transfer-zerthpay-wallet';
//     log("Making transfer request to: $url");
    
//     final requestBody = {
//       'amount': amount,
//     };
//     log("Request body: $requestBody");
    
//     final response = await http.post(
//       Uri.parse(url),
//       headers: {
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $_bearerToken',
//       },
//       body: json.encode(requestBody),
//     );

//     log("transferZerthPayToWallet response status: ${response.statusCode}");
//     log("transferZerthPayToWallet response body: ${response.body}");

//     if (response.statusCode == 200) {
//       final responseData = json.decode(response.body);
//       log("Transfer successful. Response: $responseData");
      
//       // Refresh account details after successful transfer
//       log("Refreshing account details after successful transfer");
//       await fetchAccountDetails();
      
//       notifyListeners();
//       return responseData;
//     } else {
//       log("transferZerthPayToWallet failed with status ${response.statusCode}: ${response.body}");
//       throw Exception('Transfer failed: ${response.body}');
//     }
//   } catch (e, stackTrace) {
//     log("Error in transferZerthPayToWallet: $e");
//     log("Stack trace: $stackTrace");
//     throw Exception('Transfer error: $e');
//   }
// }