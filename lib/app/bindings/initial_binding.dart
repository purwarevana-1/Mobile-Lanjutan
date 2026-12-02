import 'package:get/get.dart';

import '../data/providers/api_provider.dart';
import '../data/repositories/auth_repository.dart';
import '../modules/auth/controllers/auth_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ApiProvider(), permanent: true);
    Get.put(AuthRepository(Get.find<ApiProvider>()), permanent: true);
    Get.put(AuthController(Get.find(), Get.find()), permanent: true);
  }
}
