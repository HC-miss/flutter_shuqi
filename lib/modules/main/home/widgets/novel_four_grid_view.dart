import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shuqi/data/model/home_model.dart';
import 'package:shuqi/modules/main/home/widgets/home_novel_cover_view.dart';

import 'home_section_view.dart';

class NovelFourGridView extends StatelessWidget {
  final HomeModule cardInfo;

  const NovelFourGridView(this.cardInfo, {super.key});

  @override
  Widget build(BuildContext context) {
    var novels = cardInfo.books;
    if (novels == null || novels.length < 8) {
      return Container();
    }

    var children = novels.map((novel) => HomeNovelCoverView(novel)).toList();

    return Container(
      color: Colors.white,
      child: Column(
        children: [
          HomeSectionView(cardInfo.name),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
            child: Wrap(spacing: 15.w, runSpacing: 20.h, children: children),
          ),
          Container(height: 10.h, color: const Color(0xfff5f5f5)),
        ],
      ),
    );
  }
}
