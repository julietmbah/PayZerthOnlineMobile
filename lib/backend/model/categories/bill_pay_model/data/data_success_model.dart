class DataSuccessModel {
  Message? message;
  Data? data;

  DataSuccessModel({this.message, this.data});

  DataSuccessModel.fromJson(Map<String, dynamic> json) {
    message =
    json['message'] != null ? Message.fromJson(json['message']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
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

class Data {
  int? statusCode;
  Detals? data;
  String? message;

  Data({this.statusCode, this.data, this.message});

  Data.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    data = json['data'] != null ? Detals.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['statusCode'] = statusCode;
    if (this.data != null) {
      data['data'] = this.data?.toJson();
    }
    data['message'] = message;
    return data;
  }
}

class Detals{
  String? clientId;
  String? serviceCategoryId;
  String? reference;
  String? status;
  int? amount;
  String? id;
  Receiver? receiver;

  Detals(
      {this.clientId,
        this.serviceCategoryId,
        this.reference,
        this.status,
        this.amount,
        this.id,
        this.receiver});

  Detals.fromJson(Map<String, dynamic> json) {
    clientId = json['clientId'];
    serviceCategoryId = json['serviceCategoryId'];
    reference = json['reference'];
    status = json['status'];
    amount = json['amount'];
    id = json['id'];
    receiver = json['receiver'] != null
        ? Receiver.fromJson(json['receiver'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['clientId'] = clientId;
    data['serviceCategoryId'] = serviceCategoryId;
    data['reference'] = reference;
    data['status'] = status;
    data['amount'] = amount;
    data['id'] = id;
    if (receiver != null) {
      data['receiver'] = receiver?.toJson();
    }
    return data;
  }
}

class Receiver {
  String? number;
  String? distribution;
  String? vendType;

  Receiver({this.number, this.distribution, this.vendType});

  Receiver.fromJson(Map<String, dynamic> json) {
    number = json['number'];
    distribution = json['distribution'];
    vendType = json['vendType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['number'] = number;
    data['distribution'] = distribution;
    data['vendType'] = vendType;
    return data;
  }
}