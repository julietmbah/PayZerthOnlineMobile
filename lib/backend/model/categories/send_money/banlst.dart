class BankListModel {
  Message? message;
  Data? data;

  BankListModel({this.message, this.data});

  BankListModel.fromJson(Map<String, dynamic> json) {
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
  List<Banks>? banks;

  Data({this.banks});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['banks'] != null) {
      banks = <Banks>[];
      json['banks'].forEach((v) {
        banks?.add(Banks.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (banks != null) {
      data['banks'] = banks?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Banks {
  String? name;
  List<String>? alias;
  String? routingKey;
  dynamic logoImage;
  String? bankCode;
  String? categoryId;
  dynamic nubanCode;

  Banks(
      {this.name,
        this.alias,
        this.routingKey,
        this.logoImage,
        this.bankCode,
        this.categoryId,
        this.nubanCode});

  Banks.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    if (json['alias'] != null) {
      alias = json['alias'].cast<String>();
    }
    routingKey = json['routingKey'];
    logoImage = json['logoImage'];
    bankCode = json['bankCode'];
    categoryId = json['categoryId'];
    nubanCode = json['nubanCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['alias'] = alias;
    data['routingKey'] = routingKey;
    data['logoImage'] = logoImage;
    data['bankCode'] = bankCode;
    data['categoryId'] = categoryId;
    data['nubanCode'] = nubanCode;
    return data;
  }
}