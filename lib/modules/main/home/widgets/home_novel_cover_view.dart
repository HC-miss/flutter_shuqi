import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shuqi/core/values/app_colors.dart';
import 'package:shuqi/data/model/novel.dart';
import 'package:shuqi/routes/app_pages.dart';
import 'package:shuqi/widgets/novel_cover_image.dart';

class HomeNovelCoverView extends StatelessWidget {
  final Novel novel;

  const HomeNovelCoverView(this.novel, {super.key});

  @override
  Widget build(BuildContext context) {
    // 单个封面宽度 减去 边距 减去 间隔
    var width = (ScreenUtil().screenWidth - 15.w * 2 - 15.w * 3) / 4;

    return GestureDetector(
      onTap: () {
        Get.toNamed(AppRoutes.novelDetailPage, arguments: novel.id);
      },
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 封面
            NovelCoverImage(novel.imgUrl, width: width, height: width / 0.75),
            SizedBox(height: 5.h),
            // 标题
            Text(
              novel.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 3.h),
            // 作者
            Text(
              novel.author,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12.sp, color: AppColors.gray),
            ),
          ],
        ),
      ),
    );
  }
}
