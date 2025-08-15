import 'package:flutter/material.dart';
import 'package:shuqi/data/model/home_model.dart';
import 'package:shuqi/modules/main/home/widgets/novel_cell.dart';

import 'home_section_view.dart';

class NovelNormalCard extends StatelessWidget {
  final HomeModule cardInfo;

  const NovelNormalCard(this.cardInfo, {super.key});

  @override
  Widget build(BuildContext context) {
    var novels = cardInfo.books;
    if (novels == null || novels.length < 3) {
      return SizedBox();
    }

    List<Widget> children = [HomeSectionView(cardInfo.name)];

    for (var novel in novels) {
      children.add(NovelCell(novel));
      children.add(Divider(height: 1));
    }

    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}
