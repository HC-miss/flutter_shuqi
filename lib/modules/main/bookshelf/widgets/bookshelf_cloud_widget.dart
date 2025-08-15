import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shuqi/core/values/app_assets.dart';

class BookshelfCloudWidget extends AnimatedWidget {
  final double width;

  const BookshelfCloudWidget({
    super.key,
    required Animation<double> animation,
    required this.width,
  }) : super(listenable: animation);

  @override
  Widget build(BuildContext context) {
    var width = ScreenUtil().screenWidth;
    final animation = listenable as Animation<double>;

    return SizedBox(
      width: width,
      height: width * 0.73,
      child: Stack(
        children: [
          Positioned(
            bottom: -30.h,
            child: Image.asset(
              AppAssetsImages.bookshelfCloud0,
              fit: BoxFit.cover,
              width: width,
            ),
          ),
          Positioned(
            bottom: animation.value * -5,
            child: Opacity(
              opacity: animation.value,
              child: Image.asset(
                AppAssetsImages.bookshelfCloud1,
                fit: BoxFit.cover,
                width: width,
              ),
            ),
          ),
          Positioned(
            bottom: (1 - animation.value) * -10,
            child: Opacity(
              opacity: animation.value,
              child: Image.asset(
                AppAssetsImages.bookshelfCloud2,
                fit: BoxFit.cover,
                width: width,
              ),
            ),
          ),
          Positioned(
            bottom: (animation.value - 0.5).abs() * -15,
            child: Opacity(
              opacity: (1.0 - animation.value),
              child: Image.asset(
                AppAssetsImages.bookshelfCloud3,
                fit: BoxFit.cover,
                width: width,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
