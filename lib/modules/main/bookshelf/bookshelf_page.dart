import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shuqi/core/utils/app_logger.dart';
import 'package:shuqi/core/values/app_assets.dart';
import 'package:shuqi/core/values/app_colors.dart';
import 'package:shuqi/modules/main/bookshelf/widgets/bookshelf_header.dart';

import 'bookshelf_controller.dart';
import 'widgets/bookshelf_item_view.dart';

class BookshelfPage extends GetView<BookshelfController> {
  const BookshelfPage({super.key});

  Widget buildFavoriteView() {
    // 只有一个的话会在顶部显示 不需要列表显示了
    if (controller.favoriteNovels.length <= 1) {
      return Container();
    }

    List<Widget> children = [];
    var novels = controller.favoriteNovels.sublist(1);

    for (var novel in novels) {
      children.add(
        BookshelfItemView(
          novel: novel,
          onTap: controller.onTap,
          key: ValueKey(novel.id),
        ),
      );
    }

    // 添加一个占位符用于添加新的书
    var width = (ScreenUtil().screenWidth - 15.w * 2 - 24.w * 2) / 3;
    children.add(
      GestureDetector(
        onTap: controller.onAddTap,
        child: Container(
          key: const ValueKey("add"),
          width: width,
          height: width / 0.75,
          color: AppColors.paper,
          child: Image.asset(AppAssetsImages.bookshelfAdd),
        ),
      ),
    );
    return ListView(
      padding: EdgeInsets.zero,
      controller: controller.scrollController,
      children: [
        controller.favoriteNovels.isEmpty
            ? Container()
            : BookshelfHeader(novel: controller.favoriteNovels.first),
        Container(
          padding: EdgeInsets.fromLTRB(15.w, 20.w, 15.w, 15.w),
          child: Wrap(spacing: 24.w, runSpacing: 25.h, children: children),
        ),
      ],
    );
  }

  // 构建导航栏action
  Widget buildActions(Color iconColor) {
    return Row(
      children: <Widget>[
        SizedBox(
          height: kToolbarHeight,
          width: 44.w,
          child: Image.asset(
            AppAssetsImages.actionbarCheckin,
            color: iconColor,
          ),
        ),
        SizedBox(
          height: kToolbarHeight,
          width: 44.w,
          child: Image.asset(AppAssetsImages.actionbarSearch, color: iconColor),
        ),
        SizedBox(width: 15.w),
      ],
    );
  }

  // 构建导航栏 跟随滚动变化
  Widget _buildNavigationBar() {
    var screenUtil = ScreenUtil();

    return Stack(
      children: [
        Positioned(
          right: 0,
          child: Container(
            margin: EdgeInsets.fromLTRB(0, screenUtil.statusBarHeight, 0, 0),
            child: buildActions(Colors.white),
          ),
        ),

        Opacity(
          opacity: controller.navAlpha.value,
          child: Container(
            padding: EdgeInsets.fromLTRB(0, screenUtil.statusBarHeight, 0, 0),
            height: kToolbarHeight + screenUtil.statusBarHeight,
            color: Colors.white,
            child: Row(
              children: [
                SizedBox(width: 103.w),
                Expanded(
                  child: Text(
                    "书架",
                    style: TextStyle(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                buildActions(AppColors.darkGray),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<BookshelfController>(
        id: 'navAlpha',
        builder: (controller) {
          return AnnotatedRegion(
            value: controller.navAlpha.value > 0.5
                ? SystemUiOverlayStyle.dark
                : SystemUiOverlayStyle.light,
            child: Stack(
              children: [
                RefreshIndicator(
                  onRefresh: controller.onRefresh,
                  child: Obx(() {
                    return buildFavoriteView();
                  }),
                ),

                // 顶部导航栏
                _buildNavigationBar(),
              ],
            ),
          );
        },
      ),
    );
  }
}
