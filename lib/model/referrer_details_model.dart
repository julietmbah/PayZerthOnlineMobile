

class ReferrerDetailsModel {
  final String message;
  final UserStatsData data;

  ReferrerDetailsModel({
    required this.message,
    required this.data,
  });

  factory ReferrerDetailsModel.fromJson(Map<String, dynamic> json) {
    return ReferrerDetailsModel(
      message: json['message'] ?? '',
      data: UserStatsData.fromJson(json['data'] ?? {}),
    );
  }
}


class UserStatsData {
  final int usersCount;
  final int points;
  final int balance;
  final String code;
  final String link;

  UserStatsData({
    required this.usersCount,
    required this.points,
    required this.balance,
    required this.code,
    required this.link,
  });

  factory UserStatsData.fromJson(Map<String, dynamic> json) {
    return UserStatsData(
      usersCount: json['users_count'] ?? 0,
      points: json['points'] ?? 0,
      balance: json['balance'] ?? 0,
      code: json['code'] ?? '',
      link: json['link'] ?? '',
    );
  }
}