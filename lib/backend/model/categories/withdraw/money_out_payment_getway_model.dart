import 'dart:convert';

WithdrawInfoModel withdrawInfoModelFromJson(String str) =>
    WithdrawInfoModel.fromJson(json.decode(str));
String withdrawInfoModelToJson(WithdrawInfoModel data) =>
    json.encode(data.toJson());

class WithdrawInfoModel {
  final Message? message;
  final Data? data;

  WithdrawInfoModel({
    this.message,
    this.data,
  });

  factory WithdrawInfoModel.fromJson(Map<String, dynamic> json) =>
      WithdrawInfoModel(
        message: Message.fromJson(json["message"]),
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message?.toJson(),
        "data": data?.toJson(),
      };
}

class Data {
  final String baseCurr;
  final dynamic baseCurrRate;
  final String defaultImage;
  final String imagePath;
  final List<Gateway> gateways;
  final List<dynamic> transactions;

  Data({
    required this.baseCurr,
    required this.baseCurrRate,
    required this.defaultImage,
    required this.imagePath,
    required this.gateways,
    required this.transactions,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        baseCurr: json["base_curr"],
        baseCurrRate: json["base_curr_rate"],
        defaultImage: json["default_image"],
        imagePath: json["image_path"],
        gateways: List<Gateway>.from(
            json["gateways"].map((x) => Gateway.fromJson(x))),
        transactions: List<dynamic>.from(json["transactions"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "base_curr": baseCurr,
        "base_curr_rate": baseCurrRate,
        "default_image": defaultImage,
        "image_path": imagePath,
        "gateways": List<dynamic>.from(gateways.map((x) => x.toJson())),
        "transactions": List<dynamic>.from(transactions.map((x) => x)),
      };
}

class Gateway {
  final int id;
  final String name;
  final String? image; // ✅ Made nullable
  final String slug;
  final int code;
  final String type;
  final String alias;
  final int crypto;
  final List<String> supportedCurrencies;
  final dynamic inputFields; // ✅ Can be null
  final int status;
  final List<Currency> currencies;

  Gateway({
    required this.id,
    required this.name,
    this.image, // ✅ Optional
    required this.slug,
    required this.code,
    required this.type,
    required this.alias,
    required this.crypto,
    required this.supportedCurrencies,
    this.inputFields, // ✅ Optional
    required this.status,
    required this.currencies,
  });

  factory Gateway.fromJson(Map<String, dynamic> json) {
    try {
      print('🔄 Parsing gateway: ${json['name'] ?? 'Unknown'}');

      return Gateway(
        id: json["id"] ?? 0,
        name: json["name"] ?? '',
        image: json["image"], // ✅ Can be null
        slug: json["slug"] ?? '',
        code: json["code"] ?? 0,
        type: json["type"] ?? '',
        alias: json["alias"] ?? '',
        crypto: json["crypto"] ?? 0,

        // ✅ Safe list parsing
        supportedCurrencies: json["supported_currencies"] != null
            ? List<String>.from(
                json["supported_currencies"].map((x) => x.toString()))
            : [],

        inputFields: json["input_fields"], // ✅ Can be null
        status: json["status"] ?? 0,

        // ✅ Safe currency list parsing
        currencies: json["currencies"] != null
            ? List<Currency>.from(
                json["currencies"].map((x) => Currency.fromJson(x)))
            : [],
      );
    } catch (e) {
      print('❌ Error parsing gateway: $e');
      print('📦 Gateway JSON: $json');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "image": image,
        "slug": slug,
        "code": code,
        "type": type,
        "alias": alias,
        "crypto": crypto,
        "supported_currencies":
            List<dynamic>.from(supportedCurrencies.map((x) => x)),
        "input_fields": inputFields,
        "status": status,
        "currencies": List<dynamic>.from(currencies.map((x) => x.toJson())),
      };
}
class Currency {
  final int id;
  final int paymentGatewayId;
  final int crypto;
  final String type;
  final String name;
  final String alias;
  final String currencyCode;
  final String? currencySymbol; // ✅ Made nullable
  final String? image; // ✅ Made nullable
  final double minLimit;
  final double maxLimit;
  final double percentCharge;
  final double fixedCharge;
  final double rate;
  final String createdAt;
  final String updatedAt;

  Currency({
    required this.id,
    required this.paymentGatewayId,
    required this.crypto,
    required this.type,
    required this.name,
    required this.alias,
    required this.currencyCode,
    this.currencySymbol, // ✅ Optional
    this.image, // ✅ Optional
    required this.minLimit,
    required this.maxLimit,
    required this.percentCharge,
    required this.fixedCharge,
    required this.rate,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Currency.fromJson(Map<String, dynamic> json) {
    try {
      print('🔄 Parsing currency: ${json['name'] ?? 'Unknown'}');

      return Currency(
        id: json["id"] ?? 0,
        paymentGatewayId: json["payment_gateway_id"] ?? 0,
        crypto: json["crypto"] ?? 0,
        type: json["type"] ?? '',
        name: json["name"] ?? '',
        alias: json["alias"] ?? '',
        currencyCode: json["currency_code"] ?? '',
        currencySymbol: json["currency_symbol"], // ✅ Can be null
        image: json["image"], // ✅ Can be null

        // ✅ Convert string to double with null safety
        minLimit: _parseDouble(json["min_limit"]),
        maxLimit: _parseDouble(json["max_limit"]),
        percentCharge: _parseDouble(json["percent_charge"]),
        fixedCharge: _parseDouble(json["fixed_charge"]),
        rate: _parseDouble(json["rate"]),

        createdAt: json["created_at"] ?? '',
        updatedAt: json["updated_at"] ?? '',
      );
    } catch (e) {
      print('❌ Error parsing currency: $e');
      print('📦 Currency JSON: $json');
      rethrow;
    }
  }

  // ✅ Helper method to safely parse string/double values
  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) {
      return double.tryParse(value) ?? 0.0;
    }
    return 0.0;
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "payment_gateway_id": paymentGatewayId,
        "crypto": crypto,
        "type": type,
        "name": name,
        "alias": alias,
        "currency_code": currencyCode,
        "currency_symbol": currencySymbol,
        "image": image,
        "min_limit": minLimit.toString(),
        "max_limit": maxLimit.toString(),
        "percent_charge": percentCharge.toString(),
        "fixed_charge": fixedCharge.toString(),
        "rate": rate.toString(),
        "created_at": createdAt,
        "updated_at": updatedAt,
      };
}
class UserWallet {
  final dynamic balance;
  final String currency;

  UserWallet({
    required this.balance,
    required this.currency,
  });

  factory UserWallet.fromJson(Map<String, dynamic> json) => UserWallet(
        balance: double.parse(json["balance"] ?? "0.0"),
        currency: json["currency"],
      );

  Map<String, dynamic> toJson() => {
        "balance": balance,
        "currency": currency,
      };
}

class Message {
  final List<String> success;

  Message({
    required this.success,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        success: List<String>.from(json["success"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "success": List<dynamic>.from(success.map((x) => x)),
      };
}
