import 'package:get/get.dart';
import 'package:shuqi/core/utils/app_logger.dart';
import 'package:shuqi/data/services/setting_service.dart';
import 'package:shuqi/data/services/user_service.dart';

import 'main_state.dart';

class MainController extends GetxController {
  final MainState state = MainState();

  // 用户配置服务
  SettingService settingService = SettingService.to;

  // 用户服务
  UserService userService = UserService.to;

  var tabIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    // 变更初始设置状态
    settingService.changeSetupStatus();

    // 监听用户信息变更
    ever(userService.user, (data) {
      Log.i("user change $data");
      update();
    });
  }

  void onTap(int index) {
    tabIndex.value = index;
    update();
  }
}
