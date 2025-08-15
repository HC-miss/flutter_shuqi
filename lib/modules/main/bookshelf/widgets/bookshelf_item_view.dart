import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shuqi/data/model/novel.dart';
import 'package:shuqi/widgets/novel_cover_image.dart';

class BookshelfItemView extends StatelessWidget {
  final Novel novel;
  final Function(Novel novel) onTap;

  const BookshelfItemView({
    super.key,
    required this.novel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    var width = (Get.size.width - 15.w * 2 - 24.w * 2) / 3;

    return GestureDetector(
      onTap: () {
        onTap(novel);
      },
      child: SizedBox(
        width: width,
        child: Column(
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(color: const Color(0x22000000), blurRadius: 5.r),
                ],
              ),
              child: NovelCoverImage(
                novel.imgUrl,
                width: width,
                height: width / 0.55,
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              novel.name,
              style: TextStyle(fontSize: 14.sp, letterSpacing: 1),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
