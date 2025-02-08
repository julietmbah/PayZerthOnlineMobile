// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:qrpay/widgets/payment_link/custom_drop_down.dart';

class BrandModel {
  final String value;

  BrandModel({required this.value});

  @override
  bool operator ==(covariant BrandModel other) {
    if (identical(this, other)) return true;

    return other.value == value;
  }

  @override
  int get hashCode => value.hashCode;
}

class BrandDropdownModel implements DropdownModel {
  final BrandModel brand;

  BrandDropdownModel({required String brandValue})
      : brand = BrandModel(value: brandValue);

  @override
  String get title => brand.value;
}
