import '../../core/utils/api_exception.dart';
import '../models/dashboard_model.dart';
import '../providers/api_provider.dart';

class DashboardRepository {
  final ApiProvider _api;
  DashboardRepository(this._api);

  Future<DashboardModel> getDashboard() async {
    final json = await _api.dashboard();
    try {
      final data = json['data'] is Map ? json['data'] : json;
      return DashboardModel.fromJson(Map<String, dynamic>.from(data as Map));
    } catch (_) {
      throw const ApiException('Format data dashboard tidak sesuai.');
    }
  }
}
