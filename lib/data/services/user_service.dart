import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:shuqi/core/utils/app_logger.dart';
import 'package:shuqi/core/values/constant.dart';
import 'package:shuqi/data/model/user.dart';
import 'package:shuqi/data/services/storage_service.dart';

class UserService extends GetxService {
  /// 静态变量
  static UserService get to => Get.find<UserService>();

  Rxn<User> user = Rxn<User>(null);

  @override
  void onReady() {
    super.onReady();
    _init();
  }

  void _init() {
    loadUserFromLocal();
  }

  bool get isLogin {
    return user.value != null;
  }

  loadUserFromLocal() {
    var userJson = StorageService.to.getJSON(Constant.storageUserKey);
    if (userJson != null) {
      user.value = User.fromJson(userJson);
    }
  }

  Future<bool> saveUser() async {
    debugPrint('saveUser: ${user.value}');
    return await StorageService.to.setJSON(Constant.storageUserKey, user.value!);
  }

  Future<void> logout() async {
    await StorageService.to.remove(Constant.storageUserKey);
    user.value = null;
  }

  Future<void> login(Map<String, dynamic> userJson) async {
    var userData = User.fromJson(userJson);
    user.value = userData;
    await saveUser();
  }
}
