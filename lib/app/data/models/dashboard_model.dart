class DashboardModel {
  final int totalUser;
  final int totalRuangan;
  final int totalBooking;
  final int ruanganTersedia;

  const DashboardModel({
    required this.totalUser,
    required this.totalRuangan,
    required this.totalBooking,
    required this.ruanganTersedia,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) => DashboardModel(
        totalUser: _toInt(json['totalUser']),
        totalRuangan: _toInt(json['totalRuangan']),
        totalBooking: _toInt(json['totalBooking']),
        ruanganTersedia: _toInt(json['ruanganTersedia']),
      );

  static int _toInt(dynamic v) {
    if (v is num) return v.toInt();
    return int.tryParse(v?.toString() ?? '') ?? 0;
  }
}
