import 'package:get/get.dart';

import 'novel_detail_controller.dart';

class NovelDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NovelDetailController());
  }
}
