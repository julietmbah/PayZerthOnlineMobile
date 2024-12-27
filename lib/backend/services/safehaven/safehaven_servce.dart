import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:qrpay/backend/model/categories/bill_pay_model/tv/tv_info_model.dart';
import 'package:qrpay/backend/model/categories/bill_pay_model/bill_pay_model.dart';
import 'package:qrpay/backend/model/categories/bill_pay_model/data/data_info_model.dart';
import 'package:qrpay/backend/model/categories/bill_pay_model/tv/verfy_tv_model.dart';
import 'package:qrpay/backend/model/categories/ngn_bll_model/billCountryModel.dart';
import 'package:qrpay/backend/model/categories/ngn_bll_model/bll_response.dart';
import 'package:qrpay/backend/model/categories/ngn_bll_model/ngn_bll_model.dart';
import 'package:qrpay/backend/model/categories/virtual_card/virtual_account/virtual_account_model.dart';
import 'package:qrpay/backend/model/common/common_success_model.dart';
import 'package:qrpay/backend/model/wallets/wallets_model.dart';
import 'package:qrpay/backend/services/api_endpoint.dart';
import 'package:qrpay/backend/services/safehaven/safehaven_api_endpoint.dart';
import 'package:qrpay/backend/utils/api_method.dart';
import 'package:qrpay/backend/utils/logger.dart';

import '../../model/categories/ngn_bll_model/verifyMeterModel.dart';
import '../../utils/custom_snackbar.dart';

final log = logger(SafehavenServices);

class SafehavenServices{

  static var client = http.Client();

  //virtualAccount

  static Future<VirtualAccountModel?> virtualAccountApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).get(
        SafehavenApiEndpoint.ngnVirtualAccountUrl,
        code: 200,
      );
      if (mapResponse != null) {
        VirtualAccountModel vcModel = VirtualAccountModel.fromJson(mapResponse);
        // CustomSnackBar.success(loginModel.message.success.first.toString());
        print("::::::::::DSF::::${mapResponse}");
      return vcModel;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from VirtualAccount api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in VirtualAccountModel');
      return null;
    }
    return null;
  }

  static Future<VirtualAccountModel?> createVirtualAccountApi( Map<String, dynamic> body) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
        SafehavenApiEndpoint.createNgnVirtualAccountUrl,
        body,
        code: 200,
      );
      if (mapResponse != null) {
        VirtualAccountModel vcModel = VirtualAccountModel.fromJson(mapResponse);
        // CustomSnackBar.success(loginModel.message.success.first.toString());
        print("::::::::::DSF::::${mapResponse}");
        return vcModel;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from VirtualAccount api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in VirtualAccountModel');
      return null;
    }
    return null;
  }

  static Future<BillCountryModel?> billCountryApi() async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).get(
        SafehavenApiEndpoint.billPayCountryURL,
        code: 200,
      );
      if (mapResponse != null) {
        BillCountryModel countryModel = BillCountryModel.fromJson(mapResponse);
        // CustomSnackBar.success(loginModel.message.success.first.toString());
        print("::::::::::DSF::::${mapResponse}");
        return countryModel;
      }
    } catch (e) {
      log.e('🐞🐞🐞 err from Country api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in BillCountryModel');
      return null;
    }
    return null;
  }


  static Future<NgnBillPayInfoModel?> ngnBillPayInfoAPi() async {
    Map<String, dynamic>? mapResponse;
    try {
      final billPayInfoURL = SafehavenApiEndpoint.billPayBillerURL;
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).get(
        billPayInfoURL,
        showResult: false
      );
      if (mapResponse != null) {
        NgnBillPayInfoModel modelData = NgnBillPayInfoModel.fromJson(mapResponse);
        print("::::::::::DSF::::${mapResponse}");
        return modelData;
      }
    } catch (e) {
      print("::::::::::DSF::::${mapResponse}");
      log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in bill pay info Api');
      return null;
    }
    return null;
  }

  static Future<NgnBillPayInfoModel?> ngnSelectDataAPi( Map<String, dynamic> body ) async {
    Map<String, dynamic>? mapResponse;
    try {
      final billPayInfoURL = SafehavenApiEndpoint.billPayDataSelectURL;
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
          billPayInfoURL,
          body,
          showResult: true
      );
      if (mapResponse != null) {
        NgnBillPayInfoModel modelData = NgnBillPayInfoModel.fromJson(mapResponse);
        print("::::::::::DSF::::${mapResponse}");
        return modelData;
      }
    } catch (e) {
      print("::::::::::DSF::::${mapResponse}");
      log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in bill pay info Api');
      return null;
    }
    return null;
  }

  static Future<CommonSuccessModel?> ngnTVPayAPi(Map<String, dynamic> body) async {
    Map<String, dynamic>? mapResponse;
    try {
      final billPayInfoURL = SafehavenApiEndpoint.billPayTVURL;
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).get(
          billPayInfoURL,
          showResult: true
      );
      if (mapResponse != null) {
        CommonSuccessModel modelData = CommonSuccessModel.fromJson(mapResponse);
        print("::::::::::DSF::::${mapResponse}");
        return modelData;
      }
    } catch (e) {
      print("::::::::::DSF::::${mapResponse}");
      log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in bill pay info Api');
      return null;
    }
    return null;
  }

  static Future<VerifiedTvModel?> ngnVerifyTVAPi( Map<String, dynamic> body ) async {
    Map<String, dynamic>? mapResponse;
    try {
      final billPayInfoURL = SafehavenApiEndpoint.billPayTVVerifyURL;
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
          billPayInfoURL,
          body,
          showResult: false
      );
      if (mapResponse != null) {
        VerifiedTvModel modelData = VerifiedTvModel.fromJson(mapResponse);
        print("::::::::::DSF::::${mapResponse}");
        return modelData;
      }
    } catch (e) {
      print("::::::::::DSF::::${mapResponse}");
      log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in bill pay info Api');
      return null;
    }
    return null;
  }

  static Future<NgnBillPayInfoModel?> ngnSelectTvAPi( Map<String, dynamic> body ) async {
    Map<String, dynamic>? mapResponse;
    try {
      final billPayInfoURL = SafehavenApiEndpoint.billPayTvSelectURL;
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
          billPayInfoURL,
          body,
          showResult: true
      );
      if (mapResponse != null) {
        NgnBillPayInfoModel modelData = NgnBillPayInfoModel.fromJson(mapResponse);
        print("::::::::::DSF::::${mapResponse}");
        return modelData;
      }
    } catch (e) {
      print("::::::::::DSF::::${mapResponse}");
      log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in bill pay info Api');
      return null;
    }
    return null;
  }


  static Future<CommonSuccessModel?> ngnDataPayAPi( Map<String, dynamic> body ) async {
    Map<String, dynamic>? mapResponse;
    try {
      final billPayInfoURL = SafehavenApiEndpoint.billPayDataURL;
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
          billPayInfoURL,
          body,
          showResult: false
      );
      if (mapResponse != null) {
        CommonSuccessModel modelData = CommonSuccessModel.fromJson(mapResponse);
        print("::::::::::DSF::::${mapResponse}");
        return modelData;
      }
    } catch (e) {
      print("::::::::::DSF::::${mapResponse}");
      log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in bill pay info Api');
      return null;
    }
    return null;
  }

  static Future<DataInfoModel?> ngnAllDataAPi() async {
    Map<String, dynamic>? mapResponse;
    try {
      final billPayInfoURL = SafehavenApiEndpoint.billAllDataInfoURL;
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).get(
          billPayInfoURL,
          showResult: false
      );
      if (mapResponse != null) {
        DataInfoModel modelData = DataInfoModel.fromJson(mapResponse);
        print("::::::::::DSF::::${mapResponse}");
        return modelData;
      }
    } catch (e) {
      print("::::::::::DSF::::${mapResponse}");
      log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in bill pay info Api');
      return null;
    }
    return null;
  }
  static Future<TVInfoModel?> ngnTVInfoAPi() async {
    Map<String, dynamic>? mapResponse;
    try {
      final billPayInfoURL = SafehavenApiEndpoint.billPayTVInfoURL;
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).get(
          billPayInfoURL,
          showResult: false
      );
      if (mapResponse != null) {
        TVInfoModel modelData = TVInfoModel.fromJson(mapResponse);
        print("::::::::::DSF::::${mapResponse}");
        return modelData;
      }
    } catch (e) {
      print("::::::::::DSF::::${mapResponse}");
      log.e('🐞🐞🐞 err from bill pay info api service ==> $e 🐞🐞🐞');
      CustomSnackBar.error('Something went Wrong! in bill pay info Api');
      return null;
    }
    return null;
  }


  static Future<VerifyMeterModel?> ngnVerifyMeterApi({required Map<String, dynamic> body}) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(SafehavenApiEndpoint.billPayVerifyMeterURL, body, code: 200);
      if (mapResponse != null) {
        VerifyMeterModel modelData =  VerifyMeterModel.fromJson(mapResponse);
        // CustomSnackBar.success(modelData.message.success.first.toString());
        return modelData;
      }
    } catch (e) {
      log.e('err from verifyMeter api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  static Future<BillResponseModel?> ngnBillPayApi({required Map<String, dynamic> body}) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(
          SafehavenApiEndpoint.billPayElectricURL, body, code: 200, showResult: false
      );
      if (mapResponse != null) {
        BillResponseModel modelData = BillResponseModel.fromJson(mapResponse);

        return modelData;
      }
    } catch (e) {
      log.e('err from electrc pay api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }

  static Future<CommonSuccessModel?> ngnTopupConfirmedApi({required Map<String, dynamic> body}) async {
    Map<String, dynamic>? mapResponse;
    try {
      mapResponse = await ApiMethod(isBasic: false, isSafe: true).post(SafehavenApiEndpoint.topupConfirmedURL, body, code: 200);
      if (mapResponse != null) {
        CommonSuccessModel modelData = CommonSuccessModel.fromJson(mapResponse);
        // CustomSnackBar.success(modelData.message.success.first.toString());
        return modelData;
      }
    } catch (e) {
      log.e('err from top up api service ==> $e');
      CustomSnackBar.error('Something went Wrong!');
      return null;
    }
    return null;
  }
}