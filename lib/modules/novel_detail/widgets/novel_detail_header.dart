import 'dart:ui' as ui;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shuqi/core/values/app_assets.dart';
import 'package:shuqi/data/model/novel.dart';
import 'package:shuqi/widgets/novel_cover_image.dart';

class NovelDetailHeader extends StatelessWidget {
  final Novel? novel;

  const NovelDetailHeader({super.key, this.novel});

  Widget _buildRating() {
    List<Widget> children = [
      Text(
        '评分：${novel?.score ?? 5}分  ',
        style: TextStyle(fontSize: 14.sp, color: Color(0xfff8e71c)),
      ),
    ];

    var star = novel?.score ?? 5;

    for (var i = 0; i < 5; i++) {
      if (star < i) {
        break;
      }
      Image img;
      if (star <= i + 0.5) {
        img = Image.asset(AppAssetsImages.detailStarHalf);
      } else {
        img = Image.asset(AppAssetsImages.detailStar);
      }
      children.add(img);
      children.add(SizedBox(width: 5.w));
    }

    return Row(children: children);
  }

  Widget _buildContent() {
    final novelImg = novel == null
        ? SizedBox(width: 100.w, height: 133.w, child: Placeholder())
        : NovelCoverImage(novel!.imgUrl, width: 100.w, height: 133.w);

    return Container(
      padding: EdgeInsets.only(
        top: ScreenUtil().statusBarHeight + kToolbarHeight,
        left: 15.w,
        right: 10.w,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 封面
          novelImg,
          SizedBox(width: 15.w),
          //  内容
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 标题
              Text(
                novel?.name ?? "--",
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 10.h),

              //  作者
              Text(
                novel?.author ?? "--",
                style: TextStyle(fontSize: 14.sp, color: Colors.white),
              ),
              SizedBox(height: 10.h),

              // 字数相关
              Text(
                '${novel?.wordCount ?? "--"}万字 ${novel?.price ?? "--"}书豆/千字',
                style: TextStyle(fontSize: 14.sp, color: Colors.white),
              ),
              SizedBox(height: 10.h),

              // 评分
              _buildRating(),
              SizedBox(height: 10.h),
              // vip
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(AppAssetsImages.readIconVip),
                  Text(
                    ' 续费包月会员，万本小说免费读',
                    style: TextStyle(fontSize: 14.sp, color: Color(0xFFFEA900)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = 230.h + ScreenUtil().statusBarHeight;

    return SizedBox(
      width: double.infinity,
      height: height,
      child: Stack(
        children: [
          // 背景图片
          novel == null
              ? Image.asset(AppAssetsImages.bookshelfBg)
              : Image(
                  image: CachedNetworkImageProvider(novel!.imgUrl),
                  fit: BoxFit.fitWidth,
                  width: double.infinity,
                  height: height,
                ),
          // 遮罩
          Container(color: Color(0xbb000000), height: height),
          // 内容
          BackdropFilter(
            filter: ui.ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
            child: _buildContent(),
          ),
        ],
      ),
    );
  }
}
