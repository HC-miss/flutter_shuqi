import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shuqi/core/values/app_colors.dart';

class NovelCoverImage extends StatelessWidget {
  final String imgUrl;
  final double? width;
  final double? height;

  const NovelCoverImage(this.imgUrl, {super.key, this.width, this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(border: Border.all(color: AppColors.paper)),
      child: Image(
        image: CachedNetworkImageProvider(imgUrl),
        fit: BoxFit.cover,
        width: width,
        height: height,
      ),
    );
  }
}
