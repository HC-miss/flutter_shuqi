import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shuqi/core/values/app_assets.dart';
import 'package:shuqi/core/values/app_colors.dart';

class UserCenterCell extends StatelessWidget {
  final VoidCallback? onPressed;
  final String iconName;
  final String title;

  const UserCenterCell({
    super.key,
    required this.iconName,
    required this.title,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      horizontalTitleGap: 15.w,
      minLeadingWidth: 0,
      minVerticalPadding: 0,
      minTileHeight: 0,
      contentPadding: EdgeInsets.symmetric(vertical: 15.w, horizontal: 15.w),
      leading: Image.asset(iconName.replaceFirst("img", "assets/images")),
      title: Text(
        title,
        style: TextStyle(fontSize: 16.sp, height: 1, color: AppColors.darkGray),
      ),
      trailing: Image.asset(AppAssetsImages.arrowRight),
      onTap: onPressed,
    );
  }
}
