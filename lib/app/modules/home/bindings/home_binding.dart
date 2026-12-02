import 'package:get/get.dart';

import '../../../data/repositories/dashboard_repository.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(HomeController(Get.find<DashboardRepository>()));
  }
}
