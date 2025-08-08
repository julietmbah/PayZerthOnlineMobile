import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:qrpay/backend/utils/custom_snackbar.dart';

import '../backend/services/api_endpoint.dart';
import 'language_model.dart';

class LanguageService {
  Future<List<Language>> fetchLanguages() async {
    final response = await http.get(Uri.parse(ApiEndpoint.languagesURL));
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> languageDataList = data["data"]["languages"];
      final List<Language> languages =
          languageDataList.map((json) => Language.fromJson(json)).toList();
      return languages;
    } else {
      CustomSnackBar.error('Failed to load language data');
      throw Exception('Failed to load language data');
    }
  }
}


// //// This is for other Language app
// import 'dart:convert';
//
// import 'package:http/http.dart' as http;
// import 'package:qrpay/backend/utils/custom_snackbar.dart';
// import 'package:qrpay/language/language_response_data.dart';
//
// import '../backend/services/api_endpoint.dart';
// import 'language_model.dart';
//
// class LanguageService {
//   Future<List<Language>> fetchLanguages() async {
//     final response = await http.get(Uri.parse(ApiEndpoint.languagesURL));
//     if (response.statusCode == 200) {
//       //  final Map<String, dynamic> data = json.decode(response.body);
//       print(response);
//       final Map data = LanguageResponseData().datu;
//       final List<dynamic> languageDataList = data["data"]["languages"];
//       final List<Language> languages =
//       languageDataList.map((json) => Language.fromJson(json)).toList();
//       return languages;
//     } else {
//       CustomSnackBar.error('Failed to load language data');
//       throw Exception('Failed to load language data');
//     }
//   }
// }
