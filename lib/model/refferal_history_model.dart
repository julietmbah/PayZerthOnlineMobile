


class TrxDataModel {
  final String message;
  final List<ReferralHistoryModel>? data;

  TrxDataModel({
    required this.message,
    required this.data,
  });

  factory TrxDataModel.fromJson(Map<String, dynamic> json) {
    return TrxDataModel(
      message: json['message'] ?? '',
      data: (json['data'] as List<dynamic>?)?.map((detailsJson) => ReferralHistoryModel.fromJson(detailsJson)).toList() ?? [],
    );
  }
}



class ReferralHistoryModel {
  final int amount;
  final String title;
  final String subtitle;

  ReferralHistoryModel({
    required this.amount,
    required this.title,
    required this.subtitle,
  });

  factory ReferralHistoryModel.fromJson(Map<String, dynamic> json) {
    return ReferralHistoryModel(
      amount: json['amount'] ?? 0,
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
    );
  }
}