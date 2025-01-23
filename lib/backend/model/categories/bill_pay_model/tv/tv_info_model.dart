class TVInfoModel {
  Message? message;
  List<Tv>? data;

  TVInfoModel({this.message, this.data});

  TVInfoModel.fromJson(Map<String, dynamic> json) {
    message =
    json['message'] != null ? Message.fromJson(json['message']) : null;
    if (json['data'] != null) {
      data = <Tv>[];
      json['data'].forEach((v) {
        data?.add(Tv.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (message != null) {
      data['message'] = message?.toJson();
    }
    if (this.data != null) {
      data['data'] = this.data?.map((v) => v.toJson()).toList();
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
  String? message;
  List<Tv>? data;

  Data({this.statusCode, this.message, this.data});

  Data.fromJson(Map<String, dynamic> json) {
    statusCode = json['statusCode'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Tv>[];
      json['data'].forEach((v) {
        data?.add(Tv.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['statusCode'] = statusCode;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Tv {
  String? sId;
  String? name;
  String? identifier;
  String? service;
  String? vendor;
  bool? isFixedAmount;
  String? description;
  String? logoUrl;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Tv(
      {this.sId,
        this.name,
        this.identifier,
        this.service,
        this.vendor,
        this.isFixedAmount,
        this.description,
        this.logoUrl,
        this.createdAt,
        this.updatedAt,
        this.iV});

  Tv.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
    identifier = json['identifier'];
    service = json['service'];
    vendor = json['vendor'];
    isFixedAmount = json['isFixedAmount'];
    description = json['description'];
    logoUrl = json['logoUrl'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['name'] = name;
    data['identifier'] = identifier;
    data['service'] = service;
    data['vendor'] = vendor;
    data['isFixedAmount'] = isFixedAmount;
    data['description'] = description;
    data['logoUrl'] = logoUrl;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}