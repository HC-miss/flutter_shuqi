import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shuqi/data/model/home_model.dart';
import 'package:shuqi/modules/main/home/widgets/home_novel_cover_view.dart';
import 'package:shuqi/modules/main/home/widgets/home_section_view.dart';
import 'package:shuqi/modules/main/home/widgets/novel_grid_item.dart';

class NovelSecondHybridCard extends StatelessWidget {
  final HomeModule cardInfo;

  const NovelSecondHybridCard(this.cardInfo, {super.key});

  @override
  Widget build(BuildContext context) {
    var novels = cardInfo.books;
    if (novels == null || novels.length < 5) {
      return SizedBox();
    }

    var topNovels = novels.sublist(0, 4);
    List<Widget> children = [];
    for (var novel in topNovels) {
      children.add(HomeNovelCoverView(novel));
    }

    var bottomNovels = novels.sublist(4);
    for (var novel in bottomNovels) {
      children.add(NovelGridItem(novel));
    }

    return Container(
      color: Colors.white,
      child: Column(
        children: [
          HomeSectionView(cardInfo.name),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
            child: Wrap(spacing: 15.w, runSpacing: 15.w, children: children),
          ),
          Container(
            height: 10.h,
            color: const Color(0xfff5f5f5),
          )
        ],
      ),
    );
  }
}
