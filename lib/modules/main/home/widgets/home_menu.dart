import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shuqi/core/values/app_colors.dart';
import 'package:shuqi/data/model/home_model.dart';

class HomeMenu extends StatelessWidget {
  final List<MenuInfo> infos;

  const HomeMenu({super.key, required this.infos});

  Widget _buildMenuItem(MenuInfo info) {
    return Column(
      children: [
        Image.asset(info.icon.replaceFirst("img", "assets/images")),
        SizedBox(height: 5.h),
        Text(
          info.title,
          style: TextStyle(fontSize: 12.sp, color: AppColors.gray),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(vertical: 10.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: infos.map((info) => _buildMenuItem(info)).toList(),
      ),
    );
  }
}
