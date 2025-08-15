import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shuqi/core/values/app_colors.dart';
import 'package:shuqi/modules/login/widgets/code_button.dart';

import 'login_controller.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  ElevatedButton _buildLoginButton() {
    return ElevatedButton(
      onPressed: controller.handleLogin,
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5.r)),
      ),
      child: Text(
        '登录',
        style: TextStyle(fontSize: 16.sp, height: 1, color: Colors.white),
      ),
    );
  }

  // 构建手机号输入框
  Widget _buildPhone() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(5.r),
      ),
      child: TextField(
        controller: controller.phoneController,
        keyboardType: TextInputType.phone,
        style: TextStyle(fontSize: 14.sp, color: AppColors.darkGray),
        decoration: InputDecoration(
          hintText: '请输入手机号',
          hintStyle: TextStyle(fontSize: 14.sp, color: AppColors.gray),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildCode() {
    return Container(
      padding: EdgeInsets.only(left: 8.w),
      decoration: BoxDecoration(
        color: AppColors.paper,
        borderRadius: BorderRadius.circular(5.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller.codeController,
              keyboardType: TextInputType.phone,
              style: TextStyle(fontSize: 14.sp, color: AppColors.darkGray),
              decoration: InputDecoration(
                hintText: '请输入短信验证码',
                hintStyle: TextStyle(fontSize: 14.sp, color: AppColors.gray),
                border: InputBorder.none,
              ),
            ),
          ),

          Container(color: const Color(0xffdae3f2), width: 1, height: 40.h),

          SizedBox(width: 5.w),

          Obx(() {
            return CodeButton(
              onPressed: controller.fetchSmsCode,
              coldDownSeconds: controller.coldDownSeconds.value,
            );
          }),

          SizedBox(width: 5.w)
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20.h),

        Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildPhone(),
              SizedBox(height: 10.h),
              _buildCode(),
              SizedBox(height: 10.h),
              // 登录按钮
              _buildLoginButton(),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = controller.state;

    return Scaffold(
      appBar: AppBar(title: const Text('登录'), elevation: 0),
      backgroundColor: Colors.white,
      body: _buildBody(context),
    );
  }
}
