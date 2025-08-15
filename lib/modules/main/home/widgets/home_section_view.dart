import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shuqi/core/values/app_assets.dart';

class HomeSectionView extends StatelessWidget {
  final String title;

  const HomeSectionView(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.fromLTRB(15.w, 15.h, 0, 5.h),
      child: Row(
        children: [
          Image.asset(AppAssetsImages.homeTip),
          SizedBox(width: 10.w),
          Text(
            title,
            style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
