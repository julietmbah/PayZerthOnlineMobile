class VerifyMeterModel {
  Message? message;
  Meter? data;

  VerifyMeterModel({this.message, this.data});

  VerifyMeterModel.fromJson(Map<String, dynamic> json) {
    message =
    json['message'] != null ? Message.fromJson(json['message']) : null;
    data = json['data'] != null ? Meter.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (message != null) {
      data['message'] = message?.toJson();
    }
    if (this.data != null) {
      data['data'] = this.data?.toJson();
    }
    return data;
  }
}

class Message {
  List<String>? success;

  Message({this.success});

  Message.fromJson(Map<String, dynamic> json) {
    success = json['success'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    return data;
  }
}

class Meter {
  int? statusCode;
  String? message;
  String? sessionId;
  Data? data;

  Meter({this.statusCode, this.message, this.sessionId, this.data});

  Meter.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    sessionId = json['sessionId'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['statusCode'] = statusCode;
    data['message'] = message;
    data['sessionId'] = sessionId;
    if (this.data != null) {
      data['data'] = this.data?.toJson();
    }
    return data;
  }
}

class Data {
  String? reference;
  String? discoCode;
  String? vendType;
  String? meterNo;
  int? minVendAmount;
  int? maxVendAmount;
  dynamic outstanding;
  dynamic debtRepayment;
  String? name;
  String? address;
  String? orderId;

  Data(
      {this.reference,
        this.discoCode,
        this.vendType,
        this.meterNo,
        this.minVendAmount,
        this.maxVendAmount,
        this.outstanding,
        this.debtRepayment,
        this.name,
        this.address,
        this.orderId});

  Data.fromJson(Map<String, dynamic> json) {
    reference = json['reference'];
    discoCode = json['discoCode'];
    vendType = json['vendType'];
    meterNo = json['meterNo'];
    minVendAmount = json['minVendAmount'];
    maxVendAmount = json['maxVendAmount'];
    outstanding = json['outstanding'];
    debtRepayment = json['debtRepayment'];
    name = json['name'];
    address = json['address'];
    orderId = json['orderId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reference'] = reference;
    data['discoCode'] = discoCode;
    data['vendType'] = vendType;
    data['minVendAmount'] = minVendAmount;
    data['maxVendAmount'] = maxVendAmount;
    data['outstanding'] = outstanding;
    data['debtRepayment'] = debtRepayment;
    data['name'] = name;
    data['address'] = address;
    data['orderId'] = orderId;
    return data;
  }
}