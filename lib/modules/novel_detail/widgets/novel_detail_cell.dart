import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shuqi/core/values/app_assets.dart';
import 'package:shuqi/core/values/app_colors.dart';

class NovelDetailCell extends StatelessWidget {
  final String iconName;
  final String title;
  final String subtitle;
  final Widget? attachedWidget;
  final GestureTapCallback? onTap;

  const NovelDetailCell({
    super.key,
    required this.iconName,
    required this.title,
    required this.subtitle,
    this.attachedWidget,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          children: [
            SizedBox(
              height: 50.h,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(iconName),
                  SizedBox(width: 5.w),
                  Text(title, style: TextStyle(fontSize: 16.sp)),
                  SizedBox(width: 10.w),

                  Expanded(
                    child: Text(
                      subtitle,
                      style: TextStyle(fontSize: 14.sp, color: AppColors.gray),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  attachedWidget ?? SizedBox(),
                  SizedBox(width: 10.w),
                  Image.asset(AppAssetsImages.arrowRight),
                ],
              ),
            ),
            Divider(height: 1),
          ],
        ),
      ),
    );
  }
}
