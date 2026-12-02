import 'dart:async';

import 'package:get/get.dart';

import '../../../core/utils/api_exception.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../data/models/dashboard_model.dart';
import '../../../data/repositories/dashboard_repository.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../main/controllers/main_controller.dart';

class HomeController extends GetxController {
  final DashboardRepository _repo;
  HomeController(this._repo);

  final isLoading = false.obs;
  final hasData = false.obs;
  final errorMessage = ''.obs;
  final stats = const DashboardModel(
    totalUser: 0,
    totalRuangan: 0,
    totalBooking: 0,
    ruanganTersedia: 0,
  ).obs;

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    loadDashboard();
    _timer = Timer.periodic(const Duration(minutes: 1), (_) {
      if (Get.find<MainController>().currentIndex.value == 0) loadDashboard();
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  Future<void> loadDashboard() async {
    if (isLoading.value) return;
    isLoading.value = true;
    errorMessage.value = '';
    try {
      stats.value = await _repo.getDashboard();
      hasData.value = true;
    } on ApiException catch (e) {
      if (e.isUnauthorized) {
        await Get.find<AuthController>().logout(expired: true);
        return;
      }
      _setError(e.message, warning: e.isWarning);
    } catch (_) {
      _setError('Dashboard tidak dapat dimuat. Periksa koneksi dan coba lagi.');
    } finally {
      if (!isClosed) isLoading.value = false;
    }
  }

  void _setError(String message, {bool warning = false}) {
    if (hasData.value) {
      warning
          ? AppSnackbar.warning(message, title: 'Dashboard')
          : AppSnackbar.error(message, title: 'Dashboard gagal dimuat');
    } else {
      errorMessage.value = message;
    }
  }
}
