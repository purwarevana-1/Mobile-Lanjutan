import 'package:get/get.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../auth/controllers/auth_controller.dart';
import '../controllers/profile_controller.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ProfileController(Get.find<AuthRepository>(), Get.find<AuthController>()));
  }
}
