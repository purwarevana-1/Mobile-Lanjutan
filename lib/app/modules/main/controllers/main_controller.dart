import 'package:get/get.dart';

import '../../home/controllers/home_controller.dart';
import '../../profile/controllers/profile_controller.dart';

class MainController extends GetxController {
  final currentIndex = 0.obs;

  void changeTab(int index) {
    if (index == currentIndex.value) return;
    currentIndex.value = index;
    if (index == 0) Get.find<HomeController>().loadDashboard();
    if (index == 2) Get.find<ProfileController>().loadProfile();
  }
}
