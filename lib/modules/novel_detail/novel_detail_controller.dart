import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:shuqi/core/utils/bundle_mock.dart';
import 'package:shuqi/data/model/novel.dart';
import 'package:shuqi/data/model/novel_comment.dart';

class NovelDetailController extends GetxController {
  Novel? novel;
  List<Novel> recommendNovels = [];
  List<NovelComment> comments = [];

  ScrollController scrollController = ScrollController();

  int commentCount = 0;
  int commentMemberCount = 0;

  var navAlpha = 0.0.obs;
  var isSummaryUnfold = false.obs;

  @override
  void onInit() {
    super.onInit();

    scrollController.addListener(() {
      var offset = scrollController.offset;
      if (offset < 0) {
        if (navAlpha.value != 0) {
          navAlpha.value = 0;
          update(['navAlpha']);
        }
      } else if (offset < 50) {
        navAlpha.value = 1 - (50 - offset) / 50;
        update(['navAlpha']);
      } else if (navAlpha.value != 1) {
        navAlpha.value = 1;
        update(['navAlpha']);
      }
    });
  }

  @override
  void onReady() {
    super.onReady();
    // 获取传递的参数
    fetchData();
  }

  @override
  onClose() {
    scrollController.dispose();
    super.onClose();
  }

  // 获取数据
  Future<void> fetchData() async {
    EasyLoading.show(status: '加载中...');

    await Future.delayed(Duration(seconds: 1));

    var novelId = Get.arguments as String;

    var novelResponse = await BundleMock.mock(
      action: 'novel_detail',
      params: {'id': novelId},
    );
    var commentsResponse = await BundleMock.mock(
      action: 'novel_comment',
      params: {'id': novelId},
    );

    List<NovelComment> comments = [];
    commentsResponse.forEach((data) {
      comments.add(NovelComment.fromJson(data));
    });

    var recommendResponse = await BundleMock.mock(
      action: 'novel_recommend',
      params: {'id': novelId},
    );
    List<Novel> recommendNovels = [];
    recommendResponse.forEach((data) {
      recommendNovels.add(Novel.fromJson(data));
    });

    novel = Novel.fromJson(novelResponse);
    this.comments = comments;
    this.recommendNovels = recommendNovels;

    EasyLoading.dismiss();
    update(['NovelDetailBody']);
  }

  // 点击返回
  handleBack() {
    Get.back();
  }

  // 切换介绍显示
  handleChangeSummaryMaxLines() {
    isSummaryUnfold.toggle();
  }

  // 点击Cell操作
  handleCellTap(String category) {
    EasyLoading.showToast("点击了$category");
  }
}
