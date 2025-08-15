import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:shuqi/core/utils/bundle_mock.dart';
import 'package:shuqi/data/services/user_service.dart';

import 'login_state.dart';

class LoginController extends GetxController {
  final LoginState state = LoginState();

  UserService userService = Get.find<UserService>();

  TextEditingController phoneController = TextEditingController();
  TextEditingController codeController = TextEditingController();

  var coldDownSeconds = 0.obs;
  Timer? timer;

  @override
  void onClose() {
    phoneController.dispose();
    codeController.dispose();

    timer?.cancel();

    super.onClose();
  }

  Future<void> handleLogin() async {
    var phoneNum = phoneController.text.trim();
    var code = codeController.text.trim();

    if (phoneNum.isEmpty) {
      EasyLoading.showToast("请输入手机号");
      return;
    }

    if (!GetUtils.isPhoneNumber(phoneNum)) {
      EasyLoading.showToast("请输入正确的手机号");
      return;
    }

    if (code.isEmpty) {
      EasyLoading.showToast("请输入验证码");
      return;
    }

    EasyLoading.show(status: "登录中...");

    try {
      await Future.delayed(Duration(seconds: 2));
      var response = await BundleMock.mock(action: 'login', params: {
        'phone': phoneNum,
        'code': code,
      });
      await userService.login(response);
      Get.back();
      EasyLoading.dismiss();
    } catch (e) {
      EasyLoading.showError(e.toString());
    }
  }

  // 倒计时
  coldDown() {
    timer = Timer.periodic(Duration(seconds: 1), (Timer timer) {
      coldDownSeconds.value -= 1;

      if (coldDownSeconds.value <= 0) {
        timer.cancel();
      }
    });
  }

  Future<void> fetchSmsCode() async {
    final phoneNum = phoneController.text.trim();

    if (phoneNum.isEmpty) {
      EasyLoading.showToast("请输入手机号");
      return;
    }

    if (!GetUtils.isPhoneNumber(phoneNum)) {
      EasyLoading.showToast("请输入正确的手机号");
      return;
    }

    try {
      await Future.delayed(Duration(seconds: 3));
      coldDownSeconds.value = 60;
      coldDown();
    } catch (e) {
      EasyLoading.showError(e.toString());
    }
  }
}
