import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shuqi/data/model/novel.dart';
import 'package:shuqi/routes/app_pages.dart';

class NovelDetailToolbar extends StatelessWidget {
  final Novel? novel;

  const NovelDetailToolbar({super.key, this.novel});

  @override
  Widget build(BuildContext context) {
    final screenUtil = ScreenUtil();
    return Container(
      padding: EdgeInsets.only(bottom: screenUtil.bottomBarHeight),
      height: screenUtil.bottomBarHeight + 50.h,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: const Color(0x22000000), blurRadius: 8.r)],
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              "加书架",
              style: TextStyle(
                fontSize: 16.sp,
                color: Theme.of(context).colorScheme.primary,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 12.h),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              onPressed: () {
                // 跳转到阅读页面 开始阅读是从第一章开始 传入的是第一章的id
                Get.toNamed(AppRoutes.readerPage, arguments: novel!.firstArticleId);
              },
              child: Text(
                "开始阅读",
                style: TextStyle(
                  fontSize: 16.sp,
                  color: Colors.white,
                  height: 1,
                ),
              ),
            ),
          ),
          Expanded(
            child: Text(
              "下载",
              style: TextStyle(
                fontSize: 16.sp,
                color: Theme.of(context).colorScheme.primary,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
