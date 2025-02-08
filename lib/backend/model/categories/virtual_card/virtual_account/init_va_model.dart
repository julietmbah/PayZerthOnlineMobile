class InitVAModel {
  String? message;
  Data? data;

  InitVAModel({this.message, this.data});

  InitVAModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data?.toJson();
    }
    return data;
  }
}

class Data {
  String? verifyClientId;
  String? verifyClientType;

  Data({this.verifyClientId, this.verifyClientType});

  Data.fromJson(Map<String, dynamic> json) {
    verifyClientId = json['verify_client_id'];
    verifyClientType = json['verify_client_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['verify_client_id'] = verifyClientId;
    data['verify_client_type'] = verifyClientType;
    return data;
  }
}
