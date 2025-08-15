import 'package:get/get.dart';
import 'package:shuqi/data/services/user_service.dart';

class SettingController extends GetxController {
  UserService userService = Get.find<UserService>();

  handleLogout() async {
    await userService.logout();
    Get.back();
  }
}
