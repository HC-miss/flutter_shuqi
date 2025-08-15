import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shuqi/modules/main/user_enter/widgets/user_center_cell.dart';
import 'package:shuqi/routes/app_pages.dart';

import 'user_center_controller.dart';
import 'widgets/user_center_header.dart';

class UserCenterPage extends GetView<UserCenterController> {
  const UserCenterPage({super.key});

  Widget _buildCells(BuildContext context) {
    return Column(
      children: ListTile.divideTiles(
        context: context,
        tiles: [
          UserCenterCell(
            title: '钱包',
            iconName: 'img/me_wallet.png',
            onPressed: () {},
          ),
          UserCenterCell(
            title: '消费充值记录',
            iconName: 'img/me_record.png',
            onPressed: () {},
          ),
          UserCenterCell(
            title: '购买的书',
            iconName: 'img/me_buy.png',
            onPressed: () {},
          ),
          UserCenterCell(
            title: '我的会员',
            iconName: 'img/me_vip.png',
            onPressed: () {},
          ),
          UserCenterCell(
            title: '绑兑换码',
            iconName: 'img/me_coupon.png',
            onPressed: () {},
          ),
          UserCenterCell(
            title: '阅读之约',
            iconName: 'img/me_date.png',
            onPressed: () {},
          ),
          UserCenterCell(
            title: '我的收藏',
            iconName: 'img/me_favorite.png',
            onPressed: () {},
          ),
          UserCenterCell(
            title: '设置',
            iconName: 'img/me_setting.png',
            onPressed: () {
              Get.toNamed(AppRoutes.settingPage);
            },
          ),
        ],
      ).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: GetBuilder<UserCenterController>(
          builder: (controller) {
            return ListView(
              physics: const BouncingScrollPhysics(),
              children: [
                UserCenterHeader(),
                SizedBox(height: 10.h),
                _buildCells(context),
              ],
            );
          },
        ),
      ),
    );
  }
}
