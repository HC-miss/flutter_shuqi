import 'package:shuqi/data/services/setting_service.dart';
import 'package:shuqi/data/services/storage_service.dart';
import 'package:get/get.dart';
import 'package:shuqi/data/services/user_service.dart';


class DependencyInjection {
  static Future<void> init() async {
    // 持久化Storage
    await Get.putAsync<StorageService>(() => StorageService().init());

    // 持久化Isar
    // await Get.putAsync<IsarService>(() => IsarService().init());

    // 全局dio实例
    // Get.put<DioService>(DioService());
    // 全局设置
    Get.put<SettingService>(SettingService());
    // 用户信息
    Get.put<UserService>(UserService());
    // 全局设置
    // await Get.putAsync<SettingService>(() => SettingService().init());
    // // 全局DioClient
    // Get.put<DioClient>(DioClient());
    // // 用户信息
    // Get.put<UserService>(UserService());
  }
}
