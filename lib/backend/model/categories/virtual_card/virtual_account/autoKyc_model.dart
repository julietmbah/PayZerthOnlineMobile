class AutoKYCModel {
  Message? message;
  Data? data;

  AutoKYCModel({this.message, this.data});

  AutoKYCModel.fromJson(Map<String, dynamic> json) {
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
  List? success;

  Message({this.success});

  Message.fromJson(Map<String, dynamic> json) {
    success = json['success'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    return data;
  }
}

class Data {
  String? initiateId;
  String? verifiedType;

  Data({this.initiateId, this.verifiedType});

  Data.fromJson(Map<String, dynamic> json) {
    initiateId = json['initiateId'];
    verifiedType = json['verifiedType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['initiateId'] = initiateId;
    data['verifiedType'] = verifiedType;
    return data;
  }
}
