import 'package:get/get.dart';

import 'bookshelf/bookshelf_controller.dart';
import 'home/home_controller.dart';
import 'main_controller.dart';
import 'user_enter/user_center_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MainController());
    Get.lazyPut(() => BookshelfController());
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => UserCenterController());
  }
}
