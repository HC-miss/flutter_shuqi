import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shuqi/core/utils/app_logger.dart';
import 'package:shuqi/core/utils/bundle_mock.dart';
import 'package:shuqi/data/model/novel.dart';
import 'package:shuqi/modules/main/main_controller.dart';
import 'package:shuqi/routes/app_pages.dart';


class BookshelfController extends GetxController {
  late ScrollController scrollController = ScrollController();

  // 导航栏透明度
  Rx<double> navAlpha = 0.0.obs;

  var favoriteNovels = <Novel>[].obs;

  @override
  void onInit() {
    super.onInit();
    scrollController = ScrollController();

    scrollController.addListener(() {
      var offset = scrollController.offset;
      if (offset < 0) {
        if (navAlpha.value != 0) {
          navAlpha.value = 0;
          update(['navAlpha']);
        }
      } else if (offset < 50) {
        navAlpha.value = 1 - (50 - offset) / 50;
        update(['navAlpha']);
      } else if (navAlpha.value != 1) {
        navAlpha.value = 1;
        update(['navAlpha']);
      }
    });
  }

  @override
  void onReady() {
    super.onReady();
    fetchData();
    Log.i("初始化数据~");
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  // 下拉刷新
  Future<void> onRefresh() async {
    await fetchData();
  }

  // 点击
  void onTap(Novel novel) async {
    // 跳转到详情页
    Get.toNamed(AppRoutes.novelDetailPage, arguments: novel.id);
  }

  // 点击新增 跳转到书城
  void onAddTap() async {
    var mainController = Get.find<MainController>();
    mainController.onTap(1);
  }

  Future<void> fetchData() async {
    try {
      await Future.delayed(Duration(seconds: 2));
      // 模拟网络请求
      if (favoriteNovels.isNotEmpty) {
        favoriteNovels.value = [];
      }
      List<dynamic> favoriteResponse = await BundleMock.mock(action: "bookshelf");
      favoriteNovels.value = favoriteResponse.map((item){
        return Novel.fromJson(item);
      }).toList();
    } catch (e) {
      Log.e("异常", error: e);
    }
  }
}
