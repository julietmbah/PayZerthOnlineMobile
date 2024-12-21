
class NgnBillPayInfoModel {
  Message? message;
  List<Bills>? data;

  NgnBillPayInfoModel({this.message, this.data});

  NgnBillPayInfoModel.fromJson(Map<String, dynamic> json) {
    if (json['message'] != null) {
      message = Message.fromJson(json['message']);
    } else {
      message = null;
    }
    if (json['data'] != null) {
      data = <Bills>[];
      json['data'].forEach((v) {
        data?.add(Bills.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message?.toJson();
    data['data'] = this.data?.map((v) => v.toJson()).toList();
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

class Bills {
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

  Bills(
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

  Bills.fromJson(Map<String, dynamic> json) {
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