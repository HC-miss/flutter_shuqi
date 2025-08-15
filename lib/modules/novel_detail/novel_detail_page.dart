import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shuqi/core/values/app_assets.dart';
import 'package:shuqi/core/values/app_colors.dart';
import 'package:shuqi/modules/novel_detail/widgets/novel_comment_cell.dart';

import 'novel_detail_controller.dart';
import 'widgets/novel_detail_cell.dart';
import 'widgets/novel_detail_header.dart';
import 'widgets/novel_detail_toolbar.dart';
import 'widgets/novel_summary_view.dart';

class NovelDetailPage extends GetView<NovelDetailController> {
  const NovelDetailPage({super.key});

  // 构建导航栏
  Widget _buildNavigationBar() {
    var screenUtil = ScreenUtil();

    final navigationBarHeight = screenUtil.statusBarHeight + kToolbarHeight;

    return Stack(
      children: [
        Container(
          width: 44.w,
          height: navigationBarHeight,
          padding: EdgeInsets.only(top: screenUtil.statusBarHeight),
          child: GestureDetector(
            onTap: controller.handleBack,
            child: Image.asset(AppAssetsImages.pubBackWhite),
          ),
        ),
        Opacity(
          opacity: controller.navAlpha.value,
          child: Container(
            padding: EdgeInsets.only(top: screenUtil.statusBarHeight),
            height: navigationBarHeight,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: const Color(0x22000000), blurRadius: 8.r),
              ],
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 44.w,
                  child: GestureDetector(
                    onTap: controller.handleBack,
                    child: Image.asset(AppAssetsImages.pubBackGray),
                  ),
                ),
                Expanded(
                  child: Text(
                    controller.novel?.name ?? "",
                    style: TextStyle(fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(width: 44.w),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTags() {
    var colors = [Color(0xFFF9A19F), Color(0xFF59DDB9), Color(0xFF7EB3E7)];

    var i = 0;

    var tagWidgets =
        controller.novel?.tags.map((tag) {
          var color = colors[i % 3];

          var tagWidget = Container(
            decoration: BoxDecoration(
              border: Border.all(color: color.withAlpha(99), width: 0.5),
              borderRadius: BorderRadius.circular(3).r,
            ),
            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
            child: Text(
              tag,
              style: TextStyle(fontSize: 14, color: colors[i % 3]),
            ),
          );
          i++;
          return tagWidget;
        }).toList() ??
        [];

    return Container(
      padding: EdgeInsets.all(15).w,
      color: AppColors.white,
      child: Wrap(runSpacing: 10, spacing: 10, children: tagWidgets),
    );
  }

  Widget _buildComment(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 标题
          Container(
            padding: EdgeInsets.symmetric(vertical: 15.w),
            child: Row(
              children: [
                Image.asset(AppAssetsImages.homeTip),
                SizedBox(width: 13.w),
                Text('书友评价', style: TextStyle(fontSize: 16.sp)),
                Spacer(),
                Image.asset(AppAssetsImages.detailWriteComment),
                Text(
                  ' 写书评',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                SizedBox(width: 15.w),
              ],
            ),
          ),
          Divider(height: 1),
          // 评论内容
          Column(
            children: controller.comments
                .map((comment) => NovelCommentCell(comment))
                .toList(),
          ),
          // 查看全部
          Container(
            padding: EdgeInsets.symmetric(vertical: 15.w),
            child: Center(
              child: Text(
                '查看全部评论（${controller.novel?.commentCount ?? 0}条）',
                style: TextStyle(fontSize: 14.sp, color: AppColors.gray),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    // 构建内容
    return GetBuilder<NovelDetailController>(
      id: 'NovelDetailBody',
      builder: (controller) {
        return Column(
          children: [
            // 上部可滚动内容
            Expanded(
              // 手动刷新
              child: ListView(
                controller: controller.scrollController,
                padding: EdgeInsets.zero,
                children: [
                  // 头部封面以及作者等信息
                  NovelDetailHeader(novel: controller.novel),
                  // 介绍
                  ObxValue(
                    (data) => NovelSummaryView(
                      summary: controller.novel?.introduction ?? "",
                      isUnfold: data.value,
                      onPressed: controller.handleChangeSummaryMaxLines,
                    ),
                    controller.isSummaryUnfold,
                  ),
                  //  最新章节
                  NovelDetailCell(
                    iconName: AppAssetsImages.detailLatest,
                    title: '最新',
                    subtitle: controller.novel?.lastChapter.title ?? "--",
                    attachedWidget: Text(
                      controller.novel?.status ?? "",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: controller.novel?.status == '连载'
                            ? Colors.blue
                            : Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    onTap: () {
                      controller.handleCellTap("最新章节");
                    },
                  ),
                  //  最新目录
                  NovelDetailCell(
                    iconName: AppAssetsImages.detailChapter,
                    title: '目录',
                    subtitle: '共${controller.novel?.chapterCount ?? "--"}章',
                    onTap: () {
                      controller.handleCellTap("最新目录");
                    },
                  ),

                  // Tags
                  _buildTags(),
                  SizedBox(height: 10.h),

                  // 评价
                  _buildComment(context),
                  SizedBox(height: 10.h),
                ],
              ),
            ),
            // 底部操作栏
            NovelDetailToolbar(novel: controller.novel),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<NovelDetailController>(
        id: 'navAlpha',
        builder: (controller) {
          return AnnotatedRegion(
            value: controller.navAlpha.value > 0.5
                ? SystemUiOverlayStyle.dark
                : SystemUiOverlayStyle.light,
            child: Stack(
              children: [_buildBody(context), _buildNavigationBar()],
            ),
          );
        },
      ),
    );
  }
}
