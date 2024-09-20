import 'dart:convert';

ApiKeyModel apiKeyModelFromJson(String str) =>
    ApiKeyModel.fromJson(json.decode(str));

String apiKeyModelToJson(ApiKeyModel data) => json.encode(data.toJson());

class ApiKeyModel {
  Message message;
  Data data;

  ApiKeyModel({
    required this.message,
    required this.data,
  });

  factory ApiKeyModel.fromJson(Map<String, dynamic> json) => ApiKeyModel(
        message: Message.fromJson(json["message"]),
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "message": message.toJson(),
        "data": data.toJson(),
      };
}

class Data {
  String clientId;
  String clientSecret;
  String mode;

  Data({
    required this.clientId,
    required this.clientSecret,
    required this.mode,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        clientId: json["client_id"],
        clientSecret: json["client_secret"],
        mode: json["mode"],
      );

  Map<String, dynamic> toJson() => {
        "client_id": clientId,
        "client_secret": clientSecret,
        "mode": mode,
      };
}

class Message {
  List<String> success;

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
