import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shuqi/core/values/app_assets.dart';
import 'package:shuqi/core/values/app_colors.dart';
import 'package:shuqi/data/model/novel.dart';
import 'package:shuqi/routes/app_pages.dart';
import 'package:shuqi/widgets/novel_cover_image.dart';

import 'bookshelf_cloud_widget.dart';

class BookshelfHeader extends StatefulWidget {
  final Novel novel;

  const BookshelfHeader({super.key, required this.novel});

  @override
  State<BookshelfHeader> createState() => _BookshelfHeaderState();
}

class _BookshelfHeaderState extends State<BookshelfHeader>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    animation = Tween<double>(begin: 0, end: 1).animate(controller);

    animation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        controller.reverse();
      } else if (status == AnimationStatus.dismissed) {
        controller.forward();
      }
    });

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Widget _buildContent() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        15.w,
        ScreenUtil().statusBarHeight + kToolbarHeight,
        10.w,
        0,
      ),
      decoration: BoxDecoration(color: Colors.transparent),
      child: GestureDetector(
        onTap: () {
          // 跳转到详情页
          Get.toNamed(AppRoutes.novelDetailPage, arguments: widget.novel.id);
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 图片
            DecoratedBox(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(color: const Color(0x22000000), blurRadius: 8.r),
                ],
              ),
              child: NovelCoverImage(
                widget.novel.imgUrl,
                width: 120.w,
                height: 160.w,
              ),
            ),

            SizedBox(width: 20.w),

            // 右侧列
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.novel.name,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 20.h),
                Row(
                  children: [
                    Text(
                      '读至0.2%     继续阅读 ',
                      style: TextStyle(fontSize: 14.sp, color: AppColors.paper),
                    ),
                    Image.asset(AppAssetsImages.bookshelfContinueRead),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var width = Get.size.width;

    var bgHeight = width / 0.9;
    var height = ScreenUtil().statusBarHeight + 250.h;

    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        children: [
          // 背景图 以封面底部与Stack对齐
          Positioned(
            top: height - bgHeight,
            child: Image.asset(
              AppAssetsImages.bookshelfBg,
              fit: BoxFit.cover,
              width: width,
              height: bgHeight,
            ),
          ),

          // 底部渐变云雾
          Positioned(
            bottom: 0,
            child: BookshelfCloudWidget(animation: animation, width: width),
          ),

          // 图书以及阅读信息
          _buildContent(),
        ],
      ),
    );
  }
}
