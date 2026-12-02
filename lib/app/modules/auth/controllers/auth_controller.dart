import 'package:get/get.dart';

import '../../../core/services/storage_service.dart';
import '../../../core/utils/api_exception.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../routes/app_routes.dart';

class AuthController extends GetxController {
  final AuthRepository _repo;
  final StorageService _storage;
  AuthController(this._repo, this._storage);

  final isLoading = false.obs;
  final user = Rxn<UserModel>();
  final fieldErrors = <String, String>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _restoreCachedUser();
  }

  void _restoreCachedUser() {
    try {
      final cached = _storage.user;
      if (cached != null) user.value = UserModel.fromJson(cached);
    } catch (_) {
      user.value = null;
    }
  }

  Future<void> login(String email, String password) => _authenticate(
        () => _repo.login(email.trim(), password),
        successTitle: 'Login berhasil',
        failTitle: 'Login gagal',
      );

  Future<void> register(String name, String email, String password) => _authenticate(
        () => _repo.register(name.trim(), email.trim(), password),
        successTitle: 'Registrasi berhasil',
        failTitle: 'Registrasi gagal',
      );

  Future<void> _authenticate(
    Future<AuthResult> Function() action, {
    required String successTitle,
    required String failTitle,
  }) async {
    if (isLoading.value) return;
    isLoading.value = true;
    fieldErrors.clear();
    try {
      final result = await action();
      await _storage.saveSession(result.token, result.user.toJson());
      user.value = result.user;
      Get.offAllNamed(Routes.main);
      AppSnackbar.success('Selamat datang, ${result.user.name}.', title: successTitle);
    } on ApiException catch (e) {
      fieldErrors.assignAll(e.fieldErrors);
      if (e.isWarning) {
        AppSnackbar.warning(e.message, title: failTitle);
      } else {
        AppSnackbar.error(e.message, title: failTitle);
      }
    } catch (_) {
      AppSnackbar.error('Terjadi kesalahan tak terduga. Coba lagi.', title: failTitle);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshUser() async {
    try {
      final fresh = await _repo.me();
      await updateUser(fresh);
    } on ApiException catch (e) {
      if (e.isUnauthorized) await logout(expired: true);
    } catch (_) {
    }
  }

  Future<void> updateUser(UserModel u) async {
    user.value = u;
    try {
      await _storage.saveUser(u.toJson());
    } catch (_) {}
  }

  Future<void> logout({bool expired = false}) async {
    if (isLoading.value) return;
    isLoading.value = true;

    ApiException? serverError;
    if (!expired) {
      try {
        await _repo.logout();
      } on ApiException catch (e) {
        serverError = e;
      } catch (_) {
        serverError = const ApiException('Server tidak dapat dihubungi.');
      }
    }

    try {
      await _storage.clear();
    } catch (_) {}
    user.value = null;
    isLoading.value = false;
    Get.offAllNamed(Routes.login);

    if (expired) {
      AppSnackbar.warning('Sesi berakhir. Silakan masuk kembali.', title: 'Sesi habis');
    } else if (serverError != null) {
      AppSnackbar.warning(
        'Anda sudah keluar dari perangkat ini, tetapi server tidak merespons (${serverError.message})',
        title: 'Logout sebagian',
      );
    } else {
      AppSnackbar.success('Anda telah keluar dari akun.', title: 'Logout berhasil');
    }
  }
}
