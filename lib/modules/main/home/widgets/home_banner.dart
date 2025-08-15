import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shuqi/data/model/home_model.dart';

class HomeBanner extends StatelessWidget {
  final List<CarouselInfo> carouselInfos;

  const HomeBanner({super.key, required this.carouselInfos});

  @override
  Widget build(BuildContext context) {
    if (carouselInfos.isEmpty) {
      return SizedBox();
    }
    return Container(
      color: Colors.white,
      child: CarouselSlider(
        items: carouselInfos.map((info) {
          return Container(
            width: double.infinity,
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(5.r)),
            margin: EdgeInsets.symmetric(horizontal: 5.w),
            child: CachedNetworkImage(
              imageUrl: info.imageUrl ?? "",
              fit: BoxFit.cover,
              errorWidget: (context, url, error) {
                return Container(
                  color: Colors.grey.withAlpha(100),
                  child: Center(
                    child: Text(
                      error.toString(),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 3,
                    ),
                  ),
                );
              },
            ),
          );
        }).toList(),
        options: CarouselOptions(
          aspectRatio: 2.0,
          autoPlay: true,
          enlargeCenterPage: true,
          enlargeFactor: 0.2,
        ),
      ),
    );
  }
}
