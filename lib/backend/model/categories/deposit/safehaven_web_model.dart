class SafeHavenDataModel {
  String? type;
  Gateway? gateway;
  Currency? currency;
  Wallet? wallet;
  Amount? amount;
  String? distribute;
  dynamic response;
  String? url;

  SafeHavenDataModel(
      {this.type,
      this.gateway,
      this.currency,
      this.wallet,
      this.amount,
      this.distribute,
      this.response,
      this.url});

  SafeHavenDataModel.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    gateway =
        json['gateway'] != null ? Gateway.fromJson(json['gateway']) : null;
    currency =
        json['currency'] != null ? Currency.fromJson(json['currency']) : null;
    wallet = json['wallet'] != null ? Wallet.fromJson(json['wallet']) : null;
    amount = json['amount'] != null ? Amount.fromJson(json['amount']) : null;
    distribute = json['distribute'];
    url = json['payment_url'];
    response = json['response'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = type;
    if (gateway != null) {
      data['gateway'] = gateway?.toJson();
    }
    if (currency != null) {
      data['currency'] = currency?.toJson();
    }
    if (wallet != null) {
      data['wallet'] = wallet?.toJson();
    }
    if (amount != null) {
      data['amount'] = amount?.toJson();
    }
    data['distribute'] = distribute;
    data['payment_url'] = url;
    data['response'] = response;
    return data;
  }
}

class Gateway {
  int? id;
  String? slug;
  int? code;
  String? type;
  String? name;
  String? title;
  String? alias;
  String? image;
  List<Credentials>? credentials;
  List<String>? supportedCurrencies;
  int? crypto;
  dynamic desc;
  dynamic inputFields;
  int? status;
  int? lastEditBy;
  String? createdAt;
  String? updatedAt;
  String? env;
  List<Currencies>? currencies;

  Gateway(
      {this.id,
      this.slug,
      this.code,
      this.type,
      this.name,
      this.title,
      this.alias,
      this.image,
      this.credentials,
      this.supportedCurrencies,
      this.crypto,
      this.desc,
      this.inputFields,
      this.status,
      this.lastEditBy,
      this.createdAt,
      this.updatedAt,
      this.env,
      this.currencies});

  Gateway.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    slug = json['slug'];
    code = json['code'];
    type = json['type'];
    name = json['name'];
    title = json['title'];
    alias = json['alias'];
    image = json['image'];
    if (json['credentials'] != null) {
      credentials = <Credentials>[];
      json['credentials'].forEach((v) {
        credentials?.add(Credentials.fromJson(v));
      });
    }
    supportedCurrencies = json['supported_currencies'].cast<String>();
    crypto = json['crypto'];
    desc = json['desc'];
    inputFields = json['input_fields'];
    status = json['status'];
    lastEditBy = json['last_edit_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    env = json['env'];
    if (json['currencies'] != null) {
      currencies = <Currencies>[];
      json['currencies'].forEach((v) {
        currencies?.add(Currencies.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['slug'] = slug;
    data['code'] = code;
    data['type'] = type;
    data['name'] = name;
    data['title'] = title;
    data['alias'] = alias;
    data['image'] = image;
    if (credentials != null) {
      data['credentials'] = credentials?.map((v) => v.toJson()).toList();
    }
    data['supported_currencies'] = supportedCurrencies;
    data['crypto'] = crypto;
    data['desc'] = desc;
    data['input_fields'] = inputFields;
    data['status'] = status;
    data['last_edit_by'] = lastEditBy;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['env'] = env;
    if (currencies != null) {
      data['currencies'] = currencies?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Credentials {
  String? label;
  String? placeholder;
  String? name;
  String? value;

  Credentials({this.label, this.placeholder, this.name, this.value});

  Credentials.fromJson(Map<String, dynamic> json) {
    label = json['label'];
    placeholder = json['placeholder'];
    name = json['name'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['label'] = label;
    data['placeholder'] = placeholder;
    data['name'] = name;
    data['value'] = value;
    return data;
  }
}

class Currencies {
  int? id;
  int? paymentGatewayId;
  String? name;
  String? alias;
  String? currencyCode;
  String? currencySymbol;
  String? image;
  String? minLimit;
  String? maxLimit;
  String? percentCharge;
  String? fixedCharge;
  String? rate;
  String? createdAt;
  String? updatedAt;
  String? imageLink;

  Currencies(
      {this.id,
      this.paymentGatewayId,
      this.name,
      this.alias,
      this.currencyCode,
      this.currencySymbol,
      this.image,
      this.minLimit,
      this.maxLimit,
      this.percentCharge,
      this.fixedCharge,
      this.rate,
      this.createdAt,
      this.updatedAt,
      this.imageLink});

  Currencies.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    paymentGatewayId = json['payment_gateway_id'];
    name = json['name'];
    alias = json['alias'];
    currencyCode = json['currency_code'];
    currencySymbol = json['currency_symbol'];
    image = json['image'];
    minLimit = json['min_limit'];
    maxLimit = json['max_limit'];
    percentCharge = json['percent_charge'];
    fixedCharge = json['fixed_charge'];
    rate = json['rate'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    imageLink = json['imageLink'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['payment_gateway_id'] = paymentGatewayId;
    data['name'] = name;
    data['alias'] = alias;
    data['currency_code'] = currencyCode;
    data['currency_symbol'] = currencySymbol;
    data['image'] = image;
    data['min_limit'] = minLimit;
    data['max_limit'] = maxLimit;
    data['percent_charge'] = percentCharge;
    data['fixed_charge'] = fixedCharge;
    data['rate'] = rate;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['imageLink'] = imageLink;
    return data;
  }
}

class Currency {
  int? id;
  int? paymentGatewayId;
  String? name;
  String? alias;
  String? currencyCode;
  String? currencySymbol;
  String? image;
  String? minLimit;
  String? maxLimit;
  String? percentCharge;
  String? fixedCharge;
  String? rate;
  String? createdAt;
  String? updatedAt;
  String? imageLink;
  Gateway? gateway;

  Currency(
      {this.id,
      this.paymentGatewayId,
      this.name,
      this.alias,
      this.currencyCode,
      this.currencySymbol,
      this.image,
      this.minLimit,
      this.maxLimit,
      this.percentCharge,
      this.fixedCharge,
      this.rate,
      this.createdAt,
      this.updatedAt,
      this.imageLink,
      this.gateway});

  Currency.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    paymentGatewayId = json['payment_gateway_id'];
    name = json['name'];
    alias = json['alias'];
    currencyCode = json['currency_code'];
    currencySymbol = json['currency_symbol'];
    image = json['image'];
    minLimit = json['min_limit'];
    maxLimit = json['max_limit'];
    percentCharge = json['percent_charge'];
    fixedCharge = json['fixed_charge'];
    rate = json['rate'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    imageLink = json['imageLink'];
    gateway =
        json['gateway'] != null ? Gateway.fromJson(json['gateway']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['payment_gateway_id'] = paymentGatewayId;
    data['name'] = name;
    data['alias'] = alias;
    data['currency_code'] = currencyCode;
    data['currency_symbol'] = currencySymbol;
    data['image'] = image;
    data['min_limit'] = minLimit;
    data['max_limit'] = maxLimit;
    data['percent_charge'] = percentCharge;
    data['fixed_charge'] = fixedCharge;
    data['rate'] = rate;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['imageLink'] = imageLink;
    if (gateway != null) {
      data['gateway'] = gateway?.toJson();
    }
    return data;
  }
}

class Wallet {
  int? id;
  int? userId;
  int? currencyId;
  int? balance;
  int? status;
  String? createdAt;
  String? updatedAt;
  WalletCurrency? currency;

  Wallet(
      {this.id,
      this.userId,
      this.currencyId,
      this.balance,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.currency});

  Wallet.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    currencyId = json['currency_id'];
    balance = json['balance'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    currency = json['currency'] != null
        ? WalletCurrency.fromJson(json['currency'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['currency_id'] = currencyId;
    data['balance'] = balance;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (currency != null) {
      data['currency'] = currency?.toJson();
    }
    return data;
  }
}

class WalletCurrency {
  int? id;
  int? adminId;
  String? country;
  String? name;
  String? code;
  String? symbol;
  String? type;
  String? flag;
  String? rate;
  int? sender;
  int? receiver;
  int? defaults;
  int? status;
  String? createdAt;
  String? updatedAt;
  bool? both;
  bool? senderCurrency;
  bool? receiverCurrency;
  String? currencyImage;

  WalletCurrency(
      {this.id,
      this.adminId,
      this.country,
      this.name,
      this.code,
      this.symbol,
      this.type,
      this.flag,
      this.rate,
      this.sender,
      this.receiver,
      this.defaults,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.both,
      this.senderCurrency,
      this.receiverCurrency,
      this.currencyImage});

  WalletCurrency.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    adminId = json['admin_id'];
    country = json['country'];
    name = json['name'];
    code = json['code'];
    symbol = json['symbol'];
    type = json['type'];
    flag = json['flag'];
    rate = json['rate'];
    sender = json['sender'];
    receiver = json['receiver'];
    defaults = json['default'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    both = json['both'];
    senderCurrency = json['senderCurrency'];
    receiverCurrency = json['receiverCurrency'];
    currencyImage = json['currencyImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['admin_id'] = this.adminId;
    data['country'] = this.country;
    data['name'] = name;
    data['code'] = this.code;
    data['symbol'] = this.symbol;
    data['type'] = this.type;
    data['flag'] = this.flag;
    data['rate'] = rate;
    data['sender'] = this.sender;
    data['receiver'] = this.receiver;
    data['default'] = this.defaults;
    data['status'] = this.status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['both'] = this.both;
    data['senderCurrency'] = this.senderCurrency;
    data['receiverCurrency'] = this.receiverCurrency;
    data['currencyImage'] = this.currencyImage;
    return data;
  }
}

class Amount {
  String? exchangeRate;
  String? requestedAmount;
  String? senderCurCode;
  String? senderCurRate;
  String? receiverCurCode;
  String? receiverCurRate;
  String? percentCharge;
  String? fixedCharge;
  String? totalCharge;
  String? totalAmount;
  String? willGet;
  String? defaultCurrency;
  int? gatewayPrecision;
  int? walletPrecision;

  Amount(
      {this.exchangeRate,
      this.requestedAmount,
      this.senderCurCode,
      this.senderCurRate,
      this.receiverCurCode,
      this.receiverCurRate,
      this.percentCharge,
      this.fixedCharge,
      this.totalCharge,
      this.totalAmount,
      this.willGet,
      this.defaultCurrency,
      this.gatewayPrecision,
      this.walletPrecision});

  Amount.fromJson(Map<String, dynamic> json) {
    exchangeRate = json['exchange_rate'];
    requestedAmount = json['requested_amount'];
    senderCurCode = json['sender_cur_code'];
    senderCurRate = json['sender_cur_rate'];
    receiverCurCode = json['receiver_cur_code'];
    receiverCurRate = json['receiver_cur_rate'];
    percentCharge = json['percent_charge'];
    fixedCharge = json['fixed_charge'];
    totalCharge = json['total_charge'];
    totalAmount = json['total_amount'];
    willGet = json['will_get'];
    defaultCurrency = json['default_currency'];
    gatewayPrecision = json['gateway_precision'];
    walletPrecision = json['wallet_precision'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['exchange_rate'] = exchangeRate;
    data['requested_amount'] = requestedAmount;
    data['sender_cur_code'] = senderCurCode;
    data['sender_cur_rate'] = senderCurRate;
    data['receiver_cur_code'] = receiverCurCode;
    data['receiver_cur_rate'] = receiverCurRate;
    data['percent_charge'] = percentCharge;
    data['fixed_charge'] = fixedCharge;
    data['total_charge'] = totalCharge;
    data['total_amount'] = totalAmount;
    data['will_get'] = willGet;
    data['default_currency'] = defaultCurrency;
    data['gateway_precision'] = gatewayPrecision;
    data['wallet_precision'] = walletPrecision;
    return data;
  }
}
