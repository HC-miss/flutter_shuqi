import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shuqi/core/values/app_colors.dart';
import 'package:shuqi/data/model/novel.dart';
import 'package:shuqi/routes/app_pages.dart';
import 'package:shuqi/widgets/novel_cover_image.dart';

class NovelGridItem extends StatelessWidget {
  final Novel novel;

  const NovelGridItem(this.novel, {super.key});

  @override
  Widget build(BuildContext context) {
    // 单个封面宽度 减去 边距 减去 间隔
    var width = (ScreenUtil().screenWidth - 15.w * 2 - 15.w) / 2;

    return GestureDetector(
      onTap: () {
        Get.toNamed(AppRoutes.novelDetailPage, arguments: novel.id);
      },
      child: SizedBox(
        width: width,
        child: Row(
          children: [
            NovelCoverImage(novel.imgUrl, width: 50.w, height: 50.w / 0.75),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    novel.name,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    novel.recommendCountStr(),
                    style: TextStyle(fontSize: 12.sp, color: AppColors.gray),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
