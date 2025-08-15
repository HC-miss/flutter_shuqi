import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shuqi/core/values/app_assets.dart';
import 'package:shuqi/core/values/app_colors.dart';
import 'package:shuqi/modules/main/user_enter/user_center_controller.dart';
import 'package:shuqi/routes/app_pages.dart';

class UserCenterHeader extends GetView<UserCenterController> {
  const UserCenterHeader({super.key});

  Widget _buildItem(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 5.h),
        Text(
          subtitle,
          style: TextStyle(fontSize: 12.sp, color: AppColors.gray),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    var user = controller.userService.user;

    return GestureDetector(
      onTap: () {
        if (controller.userService.isLogin) {
          Get.toNamed(
            AppRoutes.websitePage,
            arguments: {"url": "https://lvmo.work", "title": "长亭远望的个人知识库 | 个人知识库"},
          );
        } else {
          Get.toNamed(AppRoutes.loginPage);
        }
      },
      child: Obx(() {
        return Container(
          padding: EdgeInsets.fromLTRB(20.w, 30.h, 15.w, 15.h),
          child: Row(
            children: [
              // 左侧头像
              CircleAvatar(
                radius: 40.r,
                backgroundImage:
                    user.value != null && user.value!.avatarUrl.isNotEmpty
                    ? CachedNetworkImageProvider(user.value!.avatarUrl)
                    : AssetImage(AppAssetsImages.placeholderAvatar),
              ),
              SizedBox(width: 25.w),
              // 右侧内容
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.value != null ? user.value!.nickname : "登录",
                      style: TextStyle(fontSize: 18.sp),
                    ),
                    SizedBox(height: 5.h),
                    buildItems(),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Row buildItems() {
    var user = controller.userService.user;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildItem(
          user.value != null ? user.value!.wealth.toStringAsFixed(1) : "0.0",
          "书豆余额",
        ),
        _buildItem(
          user.value != null ? user.value!.coupon.toString() : "0",
          "书券(张)",
        ),
        _buildItem(
          user.value != null ? user.value!.monthlyTicket.toString() : "0",
          "月票",
        ),
        SizedBox(),
      ],
    );
  }
}
