import 'dart:convert';

import 'package:flutter/services.dart';

class BillResponseModel {
  Message message;
  Data data;

  BillResponseModel({
    required this.message,
    required this.data,
  });

  factory BillResponseModel.fromRawJson(String str) =>
      BillResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BillResponseModel.fromJson(Map<String, dynamic> json) =>
      BillResponseModel(
        message: Message.fromJson(json["message"]),
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message.toJson(),
        "data": data.toJson(),
      };
}

class Data {
  BillData? billData;
  int? statusCode;
  String? message;

  Data({this.billData, this.message, this.statusCode});

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        billData: BillData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "data": billData?.toJson(),
      };
}

class BillData {
  String? id;
  String? status;
  String? reference;
  BillMetaData? metaData;

  BillData({this.status, this.id, this.reference, this.metaData});

  factory BillData.fromRawJson(String str) =>
      BillData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BillData.fromJson(Map<String, dynamic> json) => BillData(
        metaData: BillMetaData.fromJson(json["metaData"]),
        id: json["id"] ?? '',
        reference: json['reference'] ?? '',
        status: json['status'] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "metaData": metaData,
        "status": status,
        "reference": reference,
        "id": id,
      };
}

class BillMetaData {
  int id;
  double amountGenerated;
  double tax;
  String disco;
  String orderId;
  String receiptNo;
  String token;
  int totalAmountPaid;
  String units;

  BillMetaData({
    required this.id,
    required this.tax,
    required this.amountGenerated,
    required this.token,
    required this.totalAmountPaid,
    required this.orderId,
    required this.disco,
    required this.receiptNo,
    required this.units,
  });

  factory BillMetaData.fromRawJson(String str) =>
      BillMetaData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BillMetaData.fromJson(Map<String, dynamic> json) => BillMetaData(
        id: json["id"] ?? '',
        tax: json["tax"] ?? '',
        totalAmountPaid: json["totalAmountPaid"] ?? '',
        token: json["token"] ?? '',
        amountGenerated: json["amountGenerated"] ?? '',
        units: json["units"] ?? '',
        receiptNo: json["receiptNo"] ?? '',
        orderId: json["orderId"] ?? '',
        disco: json["disco"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "tax": tax,
        "token": token,
        "totalAmountPaid": totalAmountPaid,
        "amountGenerated": amountGenerated,
        "disco": disco,
        "receiptNo": receiptNo,
        "orderId": orderId,
        "units": units
      };
}

class Message {
  List<String> success;

  Message({
    required this.success,
  });

  factory Message.fromRawJson(String str) => Message.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        success: List<String>.from(json["success"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "success": List<dynamic>.from(success.map((x) => x)),
      };
}
