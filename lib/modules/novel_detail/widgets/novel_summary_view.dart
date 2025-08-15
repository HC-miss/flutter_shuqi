

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shuqi/core/values/app_assets.dart';

class NovelSummaryView extends StatelessWidget {
  final String summary;
  final bool isUnfold;
  final VoidCallback onPressed;

  const NovelSummaryView({super.key, required this.summary, required this.isUnfold, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Column(
        children: [
          Container(
            color: Colors.white,
            padding: EdgeInsets.all(15).w,
            child: Stack(
              alignment: AlignmentDirectional.bottomEnd,
              children: [
                Text(
                  summary,
                  style: TextStyle(fontSize: 14.sp, color: Color(0xff8a8b8b)),
                  maxLines: isUnfold ? null : 3,
                  overflow: TextOverflow.ellipsis,
                ),
                Image.asset(AppAssetsImages.detailFoldBg),
                Image.asset(isUnfold ? AppAssetsImages.detailUp : AppAssetsImages.detailDown),
              ],
            ),
          ),
          Divider(height: 1, indent: 15.h),
        ],
      ),
    );
  }
}
