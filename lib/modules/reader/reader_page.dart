import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shuqi/core/values/app_assets.dart';
import 'package:shuqi/data/model/article.dart';
import 'package:shuqi/modules/reader/widgets/reader_menu.dart';
import 'package:shuqi/modules/reader/widgets/reader_view.dart';

import 'reader_controller.dart';

class ReaderPage extends GetView<ReaderController> {
  const ReaderPage({super.key});

  // 构建背景
  Widget _buildBg() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      bottom: 0,
      child: Image.asset(AppAssetsImages.readBg, fit: BoxFit.cover),
    );
  }

  // 构建菜单
  Widget _buildMenu() {
    if (controller.isMenuVisible.isFalse) {
      return const SizedBox();
    }

    return ReaderMenu(
      chapters: controller.chapters,
      articleIndex: controller.currentArticle.value!.index,
      onTap: controller.hideMenu,
      onPreviousArticle: controller.onPreviousArticle,
      onNextArticle: controller.onNextArticle,
      onToggleChapter: controller.onToggleChapter,
    );
  }

  Widget _buildPage(BuildContext context, int index) {
    var page = index - (controller.preArticle.value?.pageCount ?? 0);

    Article article;

    if (page >= controller.currentArticle.value!.pageCount) {
      // 到达下一章了
      article = controller.nextArticle.value!;
      page = 0;
    } else if (page < 0) {
      // 到达上一章了
      article = controller.preArticle.value!;
      page = controller.preArticle.value!.pageCount - 1;
    } else {
      article = controller.currentArticle.value!;
    }

    return GestureDetector(
      // 确保点击事件生效 即便没有点击到child元素
      // HitTestBehavior.opaque 会让 Stack自身成为事件响应区域, 即使子组件未覆盖全部位置
      // behavior: HitTestBehavior.opaque,
      onTapUp: (details) {
        controller.onTap(details.globalPosition);
      },
      child: ReaderView(
        article: article,
        page: page,
        topSafeHeight: controller.topSafeHeight,
      ),
    );
  }

  Widget _buildPageView() {
    if (controller.currentArticle.value == null) {
      return const SizedBox();
    }
    // 一下构建多少页（前一章总页数，当前章总页数， 下一章总页数）
    int itemCount =
        (controller.preArticle.value?.pageCount ?? 0) +
            controller.currentArticle.value!.pageCount +
            (controller.nextArticle.value?.pageCount ?? 0);

    return PageView.builder(
      controller: controller.pageController,
      physics: const BouncingScrollPhysics(),
      itemCount: itemCount,
      itemBuilder: _buildPage,
      onPageChanged: controller.onPageChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    return controller.obx(
          (_) {
        return Scaffold(
          body: Stack(
            children: [
              // 背景
              _buildBg(),

              // 文章内容页面
              Obx(() {
                return _buildPageView();
              }),

              Obx(() {
                return _buildMenu();
              }),
            ],
          ),
        );
      },
      onLoading: Center(child: CircularProgressIndicator()),
      onEmpty: Center(child: Text('暂无数据')),
    );
  }
}
