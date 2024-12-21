class BillCountryModel {
  String? message;
  List<Country>? data;

  BillCountryModel({this.message, this.data});

  BillCountryModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      data = <Country>[];
      json['data'].forEach((v) {
        data?.add(Country.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data?.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Country {
  int? id;
  String? name;
  String? mobileCode;
  String? currencyName;
  String? currencyCode;
  String? currencySymbol;
  String? iso2;

  Country(
      {this.id,
        this.name,
        this.mobileCode,
        this.currencyName,
        this.currencyCode,
        this.currencySymbol,
        this.iso2});

  Country.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    mobileCode = json['mobile_code'];
    currencyName = json['currency_name'];
    currencyCode = json['currency_code'];
    currencySymbol = json['currency_symbol'];
    iso2 = json['iso2'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['mobile_code'] = mobileCode;
    data['currency_name'] = currencyName;
    data['currency_code'] = currencyCode;
    data['currency_symbol'] = currencySymbol;
    data['iso2'] = iso2;
    return data;
  }
}