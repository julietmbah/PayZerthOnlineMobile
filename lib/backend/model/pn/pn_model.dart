class PinModel {
  List<String>? success;

  PinModel({this.success});

  PinModel.fromJson(Map<String, dynamic> json) {
    success = json['success'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = this.success;
    return data;
  }
}
