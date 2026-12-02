import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/widgets/app_tab_bar.dart';
import '../../empty/views/empty_view.dart';
import '../../home/views/home_view.dart';
import '../../profile/views/profile_view.dart';
import '../controllers/main_controller.dart';

class MainView extends GetView<MainController> {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          body: IndexedStack(
            index: controller.currentIndex.value,
            children: const [HomeView(), EmptyView(), ProfileView()],
          ),
          bottomNavigationBar: AppTabBar(
            selectedIndex: controller.currentIndex.value,
            onSelected: controller.changeTab,
          ),
        ));
  }
}
