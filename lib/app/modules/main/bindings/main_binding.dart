import 'package:get/get.dart';

import '../../../data/providers/api_provider.dart';
import '../../../data/repositories/dashboard_repository.dart';
import '../../empty/bindings/empty_binding.dart';
import '../../home/bindings/home_binding.dart';
import '../../profile/bindings/profile_binding.dart';
import '../controllers/main_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DashboardRepository(Get.find<ApiProvider>()));
    Get.put(MainController());
    HomeBinding().dependencies();
    EmptyBinding().dependencies();
    ProfileBinding().dependencies();
  }
}
