import 'package:shuqi/core/values/constant.dart';
import 'package:get/get.dart';
import 'package:shuqi/data/services/storage_service.dart';

class SettingService extends GetxService {
  /// 静态变量
  static SettingService get to => Get.find<SettingService>();

  // 是否首次启动
  var isFinishSetup = false.obs;

  bool get isRelease => bool.fromEnvironment("dart.vm.product");

  @override
  void onReady() {
    super.onReady();
    _loadSettings();
  }

  void _loadSettings() {
    isFinishSetup.value = StorageService.to.getBool(Constant.storageDeviceFirstSetupKey) ?? true;
  }


  Future<bool> changeSetupStatus() async {
    if (!isFinishSetup.value) {
      return StorageService.to.setBool(Constant.storageDeviceFirstSetupKey, true);
    }
    return true;
  }
}
