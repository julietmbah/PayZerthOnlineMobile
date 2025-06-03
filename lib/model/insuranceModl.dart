// insurance_models.dart

class InsuranceDataResponse {
  final String message;
  final InsuranceData data;

  InsuranceDataResponse({
    required this.message,
    required this.data,
  });

  factory InsuranceDataResponse.fromJson(Map<String, dynamic> json) {
    return InsuranceDataResponse(
      message: json['message'] ?? '',
      data: InsuranceData.fromJson(json['data'] ?? {}),
    );
  }
}

class InsuranceData {
  final Map<String, String> billType;
  final List<ColorModel> colors;
  final List<EngineCapacity> engineCapacity;
  final List<StateModel> states;
  final List<VehicleMake> vehicleMakes;

  InsuranceData({
    required this.billType,
    required this.colors,
    required this.engineCapacity,
    required this.states,
    required this.vehicleMakes,
  });

  factory InsuranceData.fromJson(Map<String, dynamic> json) {
    return InsuranceData(
      billType: Map<String, String>.from(json['billType'] ?? {}),
      colors: (json['colors'] as List<dynamic>? ?? [])
          .map((e) => ColorModel.fromJson(e))
          .toList(),
      engineCapacity: (json['engineCapacity'] as List<dynamic>? ?? [])
          .map((e) => EngineCapacity.fromJson(e))
          .toList(),
      states: (json['states'] as List<dynamic>? ?? [])
          .map((e) => StateModel.fromJson(e))
          .toList(),
      vehicleMakes: (json['vehicle_makes'] as List<dynamic>? ?? [])
          .map((e) => VehicleMake.fromJson(e))
          .toList(),
    );
  }
}

class ColorModel {
  final String colourCode;
  final String colourName;

  ColorModel({
    required this.colourCode,
    required this.colourName,
  });

  factory ColorModel.fromJson(Map<String, dynamic> json) {
    return ColorModel(
      colourCode: json['ColourCode'] ?? '',
      colourName: json['ColourName'] ?? '',
    );
  }
}

class EngineCapacity {
  final String capacityCode;
  final String capacityName;

  EngineCapacity({
    required this.capacityCode,
    required this.capacityName,
  });

  factory EngineCapacity.fromJson(Map<String, dynamic> json) {
    return EngineCapacity(
      capacityCode: json['CapacityCode'] ?? '',
      capacityName: json['CapacityName'] ?? '',
    );
  }
}

class StateModel {
  final String stateCode;
  final String stateName;

  StateModel({
    required this.stateCode,
    required this.stateName,
  });

  factory StateModel.fromJson(Map<String, dynamic> json) {
    return StateModel(
      stateCode: json['StateCode'] ?? '',
      stateName: json['StateName'] ?? '',
    );
  }
}

class VehicleMake {
  final String vehicleMakeCode;
  final String vehicleMakeName;

  VehicleMake({
    required this.vehicleMakeCode,
    required this.vehicleMakeName,
  });

  factory VehicleMake.fromJson(Map<String, dynamic> json) {
    return VehicleMake(
      vehicleMakeCode: json['VehicleMakeCode'] ?? '',
      vehicleMakeName: json['VehicleMakeName'] ?? '',
    );
  }
}

class VehicleModelResponse {
  final Map<String, String> message;
  final List<VehicleModel> data;

  VehicleModelResponse({
    required this.message,
    required this.data,
  });

  factory VehicleModelResponse.fromJson(Map<String, dynamic> json) {
    return VehicleModelResponse(
      message: Map<String, String>.from(json['message'] ?? {}),
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => VehicleModel.fromJson(e))
          .toList(),
    );
  }
}

class VehicleModel {
  final String vehicleModelCode;
  final String vehicleModelName;
  final String vehicleMakeCode;

  VehicleModel({
    required this.vehicleModelCode,
    required this.vehicleModelName,
    required this.vehicleMakeCode,
  });

  factory VehicleModel.fromJson(Map<String, dynamic> json) {
    return VehicleModel(
      vehicleModelCode: json['VehicleModelCode'] ?? '',
      vehicleModelName: json['VehicleModelName'] ?? '',
      vehicleMakeCode: json['VehicleMakeCode'] ?? '',
    );
  }
}

class LgaResponse {
  final Map<String, String> message;
  final List<LgaModel> data;

  LgaResponse({
    required this.message,
    required this.data,
  });

  factory LgaResponse.fromJson(Map<String, dynamic> json) {
    return LgaResponse(
      message: Map<String, String>.from(json['message'] ?? {}),
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => LgaModel.fromJson(e))
          .toList(),
    );
  }
}

class LgaModel {
  final String lgaCode;
  final String lgaName;
  final String stateCode;

  LgaModel({
    required this.lgaCode,
    required this.lgaName,
    required this.stateCode,
  });

  factory LgaModel.fromJson(Map<String, dynamic> json) {
    return LgaModel(
      lgaCode: json['LGACode'] ?? '',
      lgaName: json['LGAName'] ?? '',
      stateCode: json['StateCode'] ?? '',
    );
  }
}

class InsurancePackageResponse {
  final Map<String, String> message;
  final List<InsurancePackage> data;

  InsurancePackageResponse({
    required this.message,
    required this.data,
  });

  factory InsurancePackageResponse.fromJson(Map<String, dynamic> json) {
    return InsurancePackageResponse(
      message: Map<String, String>.from(json['message'] ?? {}),
      data: (json['data'] as List<dynamic>? ?? [])
          .map((e) => InsurancePackage.fromJson(e))
          .toList(),
    );
  }
}

class InsurancePackage {
  final String variationCode;
  final String name;
  final String variationAmount;
  final String fixedPrice;

  InsurancePackage({
    required this.variationCode,
    required this.name,
    required this.variationAmount,
    required this.fixedPrice,
  });

  factory InsurancePackage.fromJson(Map<String, dynamic> json) {
    return InsurancePackage(
      variationCode: json['variation_code'] ?? '',
      name: json['name'] ?? '',
      variationAmount: json['variation_amount'] ?? '',
      fixedPrice: json['fixedPrice'] ?? '',
    );
  }
}
