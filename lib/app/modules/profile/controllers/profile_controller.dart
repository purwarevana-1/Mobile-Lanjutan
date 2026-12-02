import 'package:get/get.dart';

import '../../../core/utils/api_exception.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../auth/controllers/auth_controller.dart';

class ProfileController extends GetxController {
  final AuthRepository _repo;
  final AuthController _auth;
  ProfileController(this._repo, this._auth);

  final isLoading = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  Future<void> loadProfile() async {
    if (isLoading.value) return;
    isLoading.value = true;
    errorMessage.value = '';
    try {
      await _auth.updateUser(await _repo.me());
    } on ApiException catch (e) {
      if (e.isUnauthorized) {
        await _auth.logout(expired: true);
        return;
      }
      errorMessage.value = e.message;
    } catch (_) {
      errorMessage.value = 'Server tidak dapat dihubungi.';
    } finally {
      if (!isClosed) isLoading.value = false;
    }
  }

  Future<void> logout() => _auth.logout();
}
