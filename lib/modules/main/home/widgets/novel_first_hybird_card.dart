import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shuqi/data/model/home_model.dart';
import 'package:shuqi/modules/main/home/widgets/novel_cell.dart';

import 'home_section_view.dart';
import 'novel_grid_item.dart';

class NovelFirstHybridCard extends StatelessWidget {
  final HomeModule cardInfo;

  const NovelFirstHybridCard(this.cardInfo, {super.key});

  @override
  Widget build(BuildContext context) {
    var novels = cardInfo.books;
    if (novels == null || novels.length < 3) {
      return SizedBox();
    }
    List<Widget> children = [];
    var bottomNovels = novels.sublist(1);
    for (var novel in bottomNovels) {
      children.add(NovelGridItem(novel));
    }

    return Container(
      color: Colors.white,
      child: Column(
        children: [
          HomeSectionView(cardInfo.name),
          NovelCell(novels[0]),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
            child: Wrap(spacing: 15.w, runSpacing: 15.w, children: children),
          ),
          Container(height: 10.h, color: const Color(0xfff5f5f5)),
        ],
      ),
    );
  }
}
