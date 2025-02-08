class SelectDataModel {
  Message? message;
  List<Bundles>? data;

  SelectDataModel({this.message, this.data});

  SelectDataModel.fromJson(Map<String, dynamic> json) {
    message =
        json['message'] != null ? Message.fromJson(json['message']) : null;
    if (json['data'] != null) {
      data = <Bundles>[];
      json['data'].forEach((v) {
        data?.add(Bundles.fromJson(v));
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

class Bundles {
  String? validity;
  String? bundleCode;
  String? amount;
  bool? isAmountFixed;

  Bundles({this.validity, this.bundleCode, this.amount, this.isAmountFixed});

  Bundles.fromJson(Map<String, dynamic> json) {
    validity = json['validity'];
    bundleCode = json['bundleCode'];
    amount = json['amount'];
    isAmountFixed = json['isAmountFixed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['validity'] = validity;
    data['bundleCode'] = bundleCode;
    data['amount'] = amount;
    data['isAmountFixed'] = isAmountFixed;
    return data;
  }
}
