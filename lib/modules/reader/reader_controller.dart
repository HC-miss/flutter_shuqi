import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shuqi/core/utils/bundle_mock.dart';
import 'package:shuqi/core/utils/reader_page_agent.dart';
import 'package:shuqi/core/utils/screen.dart';
import 'package:shuqi/data/model/article.dart';
import 'package:shuqi/data/model/chapter.dart';
import 'package:shuqi/data/providers/article_provider.dart';
import 'package:shuqi/modules/reader/read_config.dart';

import 'reader_state.dart';
import 'reader_utils.dart';

enum PageJumpType { stay, firstPage, lastPage }

class ReaderController extends GetxController with StateMixin<ReaderState> {
  final int articleId = (Get.arguments as int);

  // 菜单是否可见
  var isMenuVisible = false.obs;
  var isLoading = false.obs;
  var pageIndex = 0.obs;
  double topSafeHeight = 0;

  // 上一页文章
  var preArticle = Rxn<Article>(null);

  // 当前页文章
  var currentArticle = Rxn<Article>(null);

  // 下一页文章
  var nextArticle = Rxn<Article>(null);

  // 章节列表
  var chapters = <Chapter>[].obs;

  PageController pageController = PageController(keepPage: true);

  @override
  void onInit() {
    super.onInit();
    pageController.addListener(onPageScroll);
    // 初始化文章信息
    setup();
  }

  @override
  void onClose() {
    pageController.dispose();
    // 恢复默认状态栏
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.onClose();
  }

  setup() async {
    // 沉浸式(隐藏状态栏) 会导致状态栏高度为0 严格来讲是安全区域高度
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
    // 延迟获取顶部安全距离
    await Future.delayed(Duration(milliseconds: 200));
    // 不能用Screen.statusBarHeight 因为它返回的是非沉浸式页面的界面数据
    topSafeHeight = Screen.topSafeHeight(Get.context!);

    List<dynamic> chaptersResponse = await BundleMock.mock(action: "catalog");
    // 获取章节列表
    chapters.value = chaptersResponse
        .map((chapterData) => Chapter.fromJson(chapterData))
        .toList();

    await resetContent(articleId, PageJumpType.stay);
    // 模拟加载数据
    await Future.delayed(Duration(seconds: 1));
    change(null, status: RxStatus.success());
  }

  onPageScroll() {
    // 得到偏移（翻过）了几个页面
    var page = pageController.offset / ScreenUtil().screenWidth;
    var nextArticlePage =
        currentArticle.value!.pageCount + (preArticle.value?.pageCount ?? 0);

    if (page >= nextArticlePage) {
      debugPrint("达到下个章节了");
      preArticle.value = currentArticle.value;
      currentArticle.value = nextArticle.value;
      nextArticle.value = null;
      // 重置页码
      pageIndex.value = 0;
      // 跳转到下一章第一页
      pageController.jumpToPage(preArticle.value!.pageCount);
      // 继续获取下一章数据
      fetchNextArticle(currentArticle.value!.nextArticleId);
    }

    if (preArticle.value != null && page <= preArticle.value!.pageCount - 1) {
      debugPrint("达到上个章节了");
      nextArticle.value = currentArticle.value;
      currentArticle.value = preArticle.value;
      preArticle.value = null;
      // 当前页码为上一章最后一页
      pageIndex.value = currentArticle.value!.pageCount - 1;
      pageController.jumpToPage(currentArticle.value!.pageCount - 1);
      // 获取上一章数据
      fetchPreviousArticle(currentArticle.value!.preArticleId);
    }
  }

  // 获取上一章数据
  fetchPreviousArticle(int articleId) async {
    if (preArticle.value != null || isLoading.isTrue || articleId == 0) {
      return;
    }
    isLoading.value = true;
    preArticle.value = await fetchArticle(articleId);
    // 保持现在显示页面，避免PageView扩充导致页面显示错误
    pageController.jumpToPage(preArticle.value!.pageCount + pageIndex.value);
    isLoading.value = false;
  }

  // 获取下一章数据
  fetchNextArticle(int articleId) async {
    if (nextArticle.value != null || isLoading.isTrue || articleId == 0) {
      return;
    }
    isLoading.value = true;
    nextArticle.value = await fetchArticle(articleId);
    isLoading.value = false;
  }

  resetContent(int articleId, PageJumpType jumpType) async {
    currentArticle.value = await fetchArticle(articleId);
    // 加载上一章
    if (currentArticle.value!.preArticleId > 0) {
      preArticle.value = await fetchArticle(currentArticle.value!.preArticleId);
    } else {
      preArticle.value = null;
    }
    // 加载下一章
    if (currentArticle.value!.nextArticleId > 0) {
      nextArticle.value = await fetchArticle(
        currentArticle.value!.nextArticleId,
      );
    } else {
      nextArticle.value = null;
    }

    // 页面跳转
    if (jumpType == PageJumpType.firstPage) {
      pageIndex.value = 0;
    } else if (jumpType == PageJumpType.lastPage) {
      pageIndex.value = currentArticle.value!.pageCount - 1;
    }
    if (jumpType != PageJumpType.stay) {
      pageController.jumpToPage(
        (preArticle.value?.pageCount ?? 0) + pageIndex.value,
      );
    }
  }

  onTap(Offset offset) async {
    double xRate = offset.dx / ScreenUtil().screenWidth;
    // 屏幕宽度三等分，分别为上一页、菜单、下一页
    if (xRate > 0.33 && xRate < 0.66) {
      // 沉浸式模式 但是显示状态栏
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
      // 延迟200毫秒 避免状态栏显示切换时，高度仍未计算
      await Future.delayed(Duration(milliseconds: 200));
      isMenuVisible.value = true;
    } else if (xRate >= 0.66) {
      nextPage();
    } else {
      previousPage();
    }
  }

  nextPage() {
    if (pageIndex.value >= currentArticle.value!.pageCount - 1 &&
        currentArticle.value!.nextArticleId == 0) {
      EasyLoading.showToast("已经是最后一页了");
      return;
    }
    pageController.nextPage(
      duration: Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
    debugPrint("nextPage");
  }

  previousPage() {
    if (pageIndex.value == 0 && currentArticle.value!.preArticleId == 0) {
      EasyLoading.showToast("已经是第一页了");
      return;
    }
    pageController.previousPage(
      duration: Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  // 隐藏菜单
  hideMenu() {
    // 启用沉浸式全屏模式
    // 使应用内容占据整个屏幕并隐藏系统状态栏和导航栏，从而提供无干扰的视觉体验
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);
    isMenuVisible.value = false;
  }

  // 跳转到上一章内容
  onPreviousArticle() {
    resetContent(currentArticle.value!.preArticleId, PageJumpType.firstPage);
  }

  // 跳转到下一章内容
  onNextArticle() {
    resetContent(currentArticle.value!.nextArticleId, PageJumpType.firstPage);
  }

  // 切换章节
  onToggleChapter(Chapter chapter) {
    resetContent(chapter.id, PageJumpType.firstPage);
  }

  onPageChanged(int index) {
    // 保证页码正确在当前章节页码区间内
    var page = index - (preArticle.value?.pageCount ?? 0);
    if (page < currentArticle.value!.pageCount && page >= 0) {
      pageIndex.value = page;
    }
  }

  Future<Article> fetchArticle(int articleId) async {
    var article = await ArticleProvider.fetchArticle(articleId);
    // 计算章节内容偏移
    var screenUtils = ScreenUtil();
    // 内容高度 20 上下边距
    var contentHeight =
        Screen.height(Get.context!) -
        topSafeHeight -
        screenUtils.bottomBarHeight -
        ReaderUtils.topOffset.h -
        ReaderUtils.bottomOffset.h -
        20.h;
    // 15 10 是左右边距
    var contentWidth = screenUtils.screenWidth - 15.w - 10.w;
    article.pageOffsets = ReaderPageAgent.getPageOffsets(
      article.content,
      contentHeight,
      contentWidth,
      ReaderConfig.instance.fontSize.sp,
    );
    return article;
  }
}
