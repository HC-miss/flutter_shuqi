import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shuqi/core/utils/screen.dart';
import 'package:shuqi/core/values/app_assets.dart';
import 'package:shuqi/core/values/app_colors.dart';
import 'package:shuqi/data/model/chapter.dart';

class ReaderMenu extends StatefulWidget {
  final List<Chapter> chapters;
  final int articleIndex;

  final VoidCallback onTap;
  final VoidCallback onPreviousArticle;
  final VoidCallback onNextArticle;
  final void Function(Chapter chapter) onToggleChapter;

  const ReaderMenu({
    super.key,
    required this.chapters,
    required this.articleIndex,
    required this.onTap,
    required this.onPreviousArticle,
    required this.onNextArticle,
    required this.onToggleChapter,
  });

  @override
  State<ReaderMenu> createState() => _ReaderMenuState();
}

class _ReaderMenuState extends State<ReaderMenu>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> animation;

  // 当前章阅读进度
  late double progressValue;

  // 底部章节提示
  bool isTipVisible = false;

  @override
  void initState() {
    super.initState();
    progressValue = widget.articleIndex / (widget.chapters.length - 1);
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    animation = Tween(begin: 0.0, end: 1.0).animate(animationController);

    animation.addListener(() {
      setState(() {});
    });

    animationController.forward();
  }

  @override
  void didUpdateWidget(covariant ReaderMenu oldWidget) {
    super.didUpdateWidget(oldWidget);
    progressValue = widget.articleIndex / (widget.chapters.length - 1);
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  hideMenu() {
    animationController.reverse();

    // 延时隐藏菜单（调用controller的方法）
    Timer(Duration(milliseconds: 200), () {
      widget.onTap();
    });

    setState(() {
      isTipVisible = false;
    });
  }

  int currentArticleIndex() {
    return ((widget.chapters.length - 1) * progressValue).toInt();
  }

  previousArticle() {
    if (widget.articleIndex == 0) {
      EasyLoading.showToast('已经是第一章了');
      return;
    }

    widget.onPreviousArticle();
    setState(() {
      isTipVisible = true;
    });
  }

  nextArticle() {
    if (widget.articleIndex == widget.chapters.length - 1) {
      EasyLoading.showToast('已经是最后一章了');
      return;
    }

    widget.onNextArticle();
    setState(() {
      isTipVisible = true;
    });
  }

  // 构建顶部操作栏
  Widget _buildTopView(BuildContext context) {
    var navigationBarHeight = Screen.navigationBarHeight(context);

    return Positioned(
      top: -navigationBarHeight * (1 - animation.value),
      left: 0,
      right: 0,
      child: Container(
        height: navigationBarHeight,
        padding: EdgeInsets.fromLTRB(5.w, Screen.topSafeHeight(context), 5.w, 0),
        decoration: BoxDecoration(
          color: AppColors.paper,
          boxShadow: [
            BoxShadow(color: const Color(0x22000000), blurRadius: 8.r),
          ],
        ),
        child: Row(
          children: [
            // 返回按钮
            GestureDetector(
              onTap: () {
                Get.back();
              },
              child: SizedBox(
                width: 44.w,
                child: Image.asset(AppAssetsImages.pubBackGray),
              ),
            ),
            Spacer(),
            GestureDetector(
              onTap: () {
                EasyLoading.showToast("点击了readIconVoice");
              },
              child: SizedBox(
                width: 44.w,
                child: Image.asset(AppAssetsImages.readIconVoice),
              ),
            ),
            GestureDetector(
              onTap: () {
                EasyLoading.showToast("点击了readIconMore");
              },
              // 可以切换为菜单组件
              child: SizedBox(
                width: 44.w,
                child: Image.asset(AppAssetsImages.readIconMore),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomView() {
    var bottomBarHeight = ScreenUtil().bottomBarHeight;

    return Positioned(
      left: 0,
      right: 0,
      bottom: -(bottomBarHeight + 110.h) * (1 - animation.value),
      child: Column(
        children: [
          _buildProgressTipView(),
          Container(
            decoration: BoxDecoration(
              color: AppColors.paper,
              boxShadow: [
                BoxShadow(color: const Color(0x22000000), blurRadius: 8.r),
              ],
            ),
            padding: EdgeInsets.only(bottom: bottomBarHeight),
            child: Column(children: [_buildProgressView(), _buildBottomMenu()]),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressView() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: previousArticle,
            child: Container(
              padding: EdgeInsets.all(20.w),
              child: Image.asset(AppAssetsImages.readIconChapterPrevious),
            ),
          ),
          Expanded(
            child: Slider(
              value: progressValue,
              onChanged: (double value) {
                setState(() {
                  isTipVisible = true;
                  progressValue = value;
                });
              },
              // 拉到终点下一章
              onChangeEnd: (double value) {
                Chapter chapter = widget.chapters[currentArticleIndex()];
                widget.onToggleChapter(chapter);
              },
              inactiveColor: AppColors.gray,
            ),
          ),
          GestureDetector(
            onTap: nextArticle,
            child: Container(
              padding: EdgeInsets.all(20.w),
              child: Image.asset(AppAssetsImages.readIconChapterNext),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomMenu() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildBottomItem('目录', AppAssetsImages.readIconCatalog),
        _buildBottomItem('亮度', AppAssetsImages.readIconBrightness),
        _buildBottomItem('字体', AppAssetsImages.readIconFont),
        _buildBottomItem('设置', AppAssetsImages.readIconSetting),
      ],
    );
  }

  Widget _buildBottomItem(String title, String icon) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 7.h),
      child: Column(
        children: [
          Image.asset(icon),
          SizedBox(height: 5.h),
          Text(
            title,
            style: TextStyle(fontSize: 12.sp, color: AppColors.darkGray),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressTipView() {
    if (!isTipVisible) {
      return SizedBox();
    }

    Chapter chapter = widget.chapters[currentArticleIndex()];
    double percentage = chapter.index / (widget.chapters.length - 1) * 100;

    return Container(
      decoration: BoxDecoration(
        color: Color(0xff00C88D),
        borderRadius: BorderRadius.circular(5).r,
      ),
      margin: EdgeInsets.only(left: 15.w, right: 15.w, bottom: 10.h),
      padding: EdgeInsets.all(15.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            chapter.title,
            style: TextStyle(color: Colors.white, fontSize: 16.sp),
          ),
          Text(
            '${percentage.toStringAsFixed(1)}%',
            style: TextStyle(color: AppColors.lightGray, fontSize: 12.sp),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 可点击的背景
        GestureDetector(
          onTapDown: (_) {
            hideMenu();
          },
          child: Container(color: Colors.transparent),
        ),
        _buildTopView(context),
        _buildBottomView(),
      ],
    );
  }
}
