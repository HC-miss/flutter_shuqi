import 'package:get/get.dart';
import 'package:shuqi/data/services/user_service.dart';

class UserCenterController extends GetxController {
  /// 静态变量
  UserService userService = Get.find<UserService>();

  void handleCellPressed(String title) {
    switch (title) {
      case '钱包':
        break;
      case '消费充值记录':
        break;
      case '购买的书':
        break;
      case '我的会员':
        break;
      case '绑兑换码':
        break;
      case '阅读之约':
        break;
      case '我的收藏':
        break;
      case '设置':
        break;
    }
  }
}
