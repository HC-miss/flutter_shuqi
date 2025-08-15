import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shuqi/data/model/article.dart';
import 'package:shuqi/modules/reader/read_config.dart';
import 'package:shuqi/modules/reader/reader_utils.dart';

import 'reader_overlayer.dart';

class ReaderView extends StatelessWidget {
  final Article article;
  final int page;
  final double topSafeHeight;

  const ReaderView({
    super.key,
    required this.article,
    required this.page,
    required this.topSafeHeight,
  });

  Widget _buildContent(Article article, int pageIndex) {
    String content = article.stringAtPageIndex(pageIndex);

    if (content.startsWith('\n')) {
      content = content.substring(1);
    }

    var screenUtils = ScreenUtil();

    return Container(
      color: Colors.transparent,
      margin: EdgeInsets.only(
        left: 15.w,
        right: 10.w,
        top: topSafeHeight + ReaderUtils.topOffset.h,
        bottom: screenUtils.bottomBarHeight + ReaderUtils.bottomOffset.h,
      ),
      child: Text.rich(
        // TODO 加了TextAlign.justify后，会导致首行没缩进
        // textAlign: TextAlign.justify,
        style: TextStyle(fontSize: ReaderConfig.instance.fontSize.sp),
        TextSpan(
          children: [
            TextSpan(
              text: content,
              // style: TextStyle(fontSize: ReaderConfig.instance.fontSize.sp),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ReaderOverlayer(
          article: article,
          page: page,
          topSafeHeight: topSafeHeight,
        ),
        _buildContent(article, page),
      ],
    );
  }
}
