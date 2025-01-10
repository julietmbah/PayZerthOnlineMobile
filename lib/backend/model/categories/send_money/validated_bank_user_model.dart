class ValidatedBankUserModel {
  String? message;
  Data? data;

  ValidatedBankUserModel({this.message, this.data});

  ValidatedBankUserModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data?.toJson();
    }
    return data;
  }
}

class Data {
  String? responseCode;
  String? responseMessage;
  String? sessionId;
  String? bankCode;
  String? accountNumber;
  String? accountName;
  String? kycLevel;
  String? bvn;

  Data(
      {this.responseCode,
        this.responseMessage,
        this.sessionId,
        this.bankCode,
        this.accountNumber,
        this.accountName,
        this.kycLevel,
        this.bvn});

  Data.fromJson(Map<String, dynamic> json) {
    responseCode = json['responseCode'];
    responseMessage = json['responseMessage'];
    sessionId = json['sessionId'];
    bankCode = json['bankCode'];
    accountNumber = json['accountNumber'];
    accountName = json['accountName'];
    kycLevel = json['kycLevel'];
    bvn = json['bvn'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['responseCode'] = responseCode;
    data['responseMessage'] = responseMessage;
    data['sessionId'] = sessionId;
    data['bankCode'] = bankCode;
    data['accountNumber'] = accountNumber;
    data['accountName'] = accountName;
    data['kycLevel'] = kycLevel;
    data['bvn'] = bvn;
    return data;
  }
}