import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shuqi/core/values/app_colors.dart';
import 'package:shuqi/data/model/novel.dart';
import 'package:shuqi/routes/app_pages.dart';
import 'package:shuqi/widgets/novel_cover_image.dart';

class NovelCell extends StatelessWidget {
  final Novel novel;

  const NovelCell(this.novel, {super.key});

  Widget _buildTags(String title, Color color) {
    return Container(
      padding: EdgeInsets.fromLTRB(5.w, 2.h, 5.w, 3.h),
      decoration: BoxDecoration(
        border: Border.all(color: color.withAlpha(99), width: 0.5),
        borderRadius: BorderRadius.circular(3.r),
      ),
      child: Text(
        title,
        style: TextStyle(fontSize: 11.sp, color: color),
      ),
    );
  }

  Widget _buildRight(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          novel.name,
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 5.h),
        Text(
          novel.introduction,
          style: TextStyle(fontSize: 14.sp, color: AppColors.gray),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 5.h),
        Row(
          children: [
            Text(
              novel.author,
              style: TextStyle(fontSize: 14.sp, color: AppColors.gray),
            ),
            Spacer(),
            _buildTags(
              novel.status,
              novel.status == '连载'
                  ? Colors.blue
                  : Theme.of(context).colorScheme.primary,
            ),
            SizedBox(width: 5.w),
            _buildTags(novel.type, AppColors.gray),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(AppRoutes.novelDetailPage, arguments: novel.id);
      },
      child: Container(
        padding: EdgeInsets.all(15).w,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NovelCoverImage(novel.imgUrl, width: 70.w, height: 70.w / 0.75),
            SizedBox(width: 15.w),
            Expanded(child: _buildRight(context)),
          ],
        ),
      ),
    );
  }
}
