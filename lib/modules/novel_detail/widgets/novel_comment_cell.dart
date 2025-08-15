import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shuqi/core/values/app_colors.dart';
import 'package:shuqi/data/model/novel_comment.dart';

class NovelCommentCell extends StatelessWidget {
  final NovelComment comment;

  const NovelCommentCell(this.comment, {super.key});

  Widget _buildContent() {
    return Container(
      padding: EdgeInsets.all(15).w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 评论人信息
          Row(
            children: [
              // 头像
              CircleAvatar(
                radius: 13.r,
                backgroundImage: CachedNetworkImageProvider(comment.avatar),
              ),
              // 名称
              SizedBox(width: 10.w),
              Text(
                comment.nickname,
                style: TextStyle(fontSize: 14.sp, color: AppColors.gray),
              ),
            ],
          ),

          // 评论内容
          Container(
            padding: EdgeInsets.fromLTRB(35.w, 15.w, 15.w, 0),
            child: Text(comment.content, style: TextStyle(fontSize: 16.sp)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [_buildContent(), Divider(height: 1)]);
  }
}
