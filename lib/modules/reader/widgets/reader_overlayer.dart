import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:shuqi/core/values/app_colors.dart';
import 'package:shuqi/data/model/article.dart';
import 'package:shuqi/modules/reader/widgets/battery_view.dart';

/// ReaderOverlayer 阅读页面的叠加层 主要用于显示顶部章节名字以及底部电量、时间等信息
class ReaderOverlayer extends StatelessWidget {
  final Article article;
  final int page;
  final double topSafeHeight;

  const ReaderOverlayer({super.key, required this.article, required this.page, required this.topSafeHeight});

  @override
  Widget build(BuildContext context) {
    var format = DateFormat('HH:mm');
    var time = format.format(DateTime.now());
    ScreenUtil screenUtils = ScreenUtil();

    return Container(
      // 设置Color 让组件可以被响应点击事件
      color: Colors.transparent,
      padding: EdgeInsets.fromLTRB(15.w, topSafeHeight + 10.h, 15.w, screenUtils.bottomBarHeight + 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 顶部显示
          Text(
            article.title,
            style: TextStyle(fontSize: 14.sp, color: AppColors.golden),
          ),

          // 填充
          Spacer(),

          // 底部显示
          Row(
            children: [
              // 电量
              BatteryView(),
              SizedBox(width: 10.w),

              //  时间
              Text(
                time,
                style: TextStyle(fontSize: 11.sp, color: AppColors.golden),
              ),
              // 填充
              Spacer(),

              // 页码
              Text(
                '第${page + 1}页',
                style: TextStyle(fontSize: 11.sp, color: AppColors.golden),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
