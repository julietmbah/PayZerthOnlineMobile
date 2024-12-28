class SafeHavenDataModel {
  Message? message;
  Data? data;

  SafeHavenDataModel({this.message, this.data});

  SafeHavenDataModel.fromJson(Map<String, dynamic> json) {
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
  String? gatewayType;
  String? gatewayCurrencyName;
  String? alias;
  String? identify;
  PaymentInformation? paymentInformation;
  String? url;
  String? method;
  String? amount;

  Data(
      {this.gatewayType,
        this.gatewayCurrencyName,
        this.alias,
        this.identify,
        this.paymentInformation,
        this.url,
        this.method});

  Data.fromJson(Map<String, dynamic> json) {
    gatewayType = json['gateway_type'];
    gatewayCurrencyName = json['gateway_currency_name'];
    alias = json['alias'];
    identify = json['identify'];
    paymentInformation = json['payment_information'] != null
        ? PaymentInformation.fromJson(json['payment_information'])
        : null;
    url = json['url'];
    method = json['method'];
    amount = json['amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['gateway_type'] = gatewayType;
    data['gateway_currency_name'] = gatewayCurrencyName;
    data['alias'] = alias;
    data['identify'] = identify;
    if (paymentInformation != null) {
      data['payment_information'] = paymentInformation?.toJson();
    }
    data['url'] = url;
    data['method'] = method;
    data['amount'] = amount;
    return data;
  }
}

class PaymentInformation {
  String? trx;
  String? gatewayCurrencyName;
  String? requestAmount;
  String? exchangeRate;
  String? totalCharge;
  String? willGet;
  String? payableAmount;

  PaymentInformation(
      {this.trx,
        this.gatewayCurrencyName,
        this.requestAmount,
        this.exchangeRate,
        this.totalCharge,
        this.willGet,
        this.payableAmount});

  PaymentInformation.fromJson(Map<String, dynamic> json) {
    trx = json['trx'];
    gatewayCurrencyName = json['gateway_currency_name'];
    requestAmount = json['request_amount'];
    exchangeRate = json['exchange_rate'];
    totalCharge = json['total_charge'];
    willGet = json['will_get'];
    payableAmount = json['payable_amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['trx'] = trx;
    data['gateway_currency_name'] = gatewayCurrencyName;
    data['request_amount'] = requestAmount;
    data['exchange_rate'] = exchangeRate;
    data['total_charge'] = totalCharge;
    data['will_get'] = willGet;
    data['payable_amount'] = payableAmount;
    return data;
  }
}