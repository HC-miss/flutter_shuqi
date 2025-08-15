import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shuqi/core/utils/app_logger.dart';
import 'package:shuqi/core/values/app_assets.dart';
import 'package:shuqi/modules/main/bookshelf/bookshelf_page.dart';
import 'package:shuqi/modules/main/home/home_page.dart';
import 'package:shuqi/modules/main/user_enter/user_center_page.dart';

import 'main_controller.dart';

class MainPage extends GetView<MainController> {
  const MainPage({super.key});

  Widget _buildBody() {
    return IndexedStack(
      index: controller.tabIndex.value,
      children: [BookshelfPage(), HomePage(), UserCenterPage()],
    );
  }

  // 构建底部导航栏
  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: controller.tabIndex.value,
      onTap: controller.onTap,
      items: [
        BottomNavigationBarItem(
          icon: Image.asset(AppAssetsImages.tabBookshelfN),
          activeIcon: Image.asset(AppAssetsImages.tabBookshelfP),
          label: '书架',
        ),
        BottomNavigationBarItem(
          icon: Image.asset(AppAssetsImages.tabBookstoreN),
          activeIcon: Image.asset(AppAssetsImages.tabBookstoreP),
          label: '书城',
        ),
        BottomNavigationBarItem(
          icon: Image.asset(AppAssetsImages.tabMeN),
          activeIcon: Image.asset(AppAssetsImages.tabMeP),
          label: '我的',
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MainController>(
      builder: (controller) {
        return Scaffold(
          body: _buildBody(),
          bottomNavigationBar: _buildBottomNavigationBar(),
        );
      },
    );
  }
}
