import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'setting_controller.dart';

class SettingPage extends GetView<SettingController> {
  const SettingPage({super.key});

  List<Widget> _buildChildren() {
    List<Widget> children = [];

    if (controller.userService.isLogin) {
      children.add(
        GestureDetector(
          onTap: controller.handleLogout,
          child: Container(
            // height: 50.h,
            color: Colors.white,
            padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
            child: Text(
              "退出登录",
              style: TextStyle(fontSize: 16.sp, color: Colors.red),
            ),
          ),
        ),
      );
    }

    return children;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('设置'), elevation: 0.5),
      body: ListView(children: _buildChildren()),
    );
  }
}
