class SelectTvModel {
  Message? message;
  List<Packages>? data;

  SelectTvModel({this.message, this.data});

  SelectTvModel.fromJson(Map<String, dynamic> json) {
    message =
        json['message'] != null ? Message.fromJson(json['message']) : null;
    if (json['data'] != null) {
      data = <Packages>[];
      json['data'].forEach((v) {
        data?.add(Packages.fromJson(v));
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

class Packages {
  String? name;
  String? bundleCode;
  int? amount;
  bool? isAmountFixed;

  Packages({this.name, this.bundleCode, this.amount, this.isAmountFixed});

  Packages.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    bundleCode = json['bundleCode'];
    amount = json['amount'];
    isAmountFixed = json['isAmountFixed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['bundleCode'] = bundleCode;
    data['amount'] = amount;
    data['isAmountFixed'] = isAmountFixed;
    return data;
  }
}
