import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shuqi/core/values/app_colors.dart';

import 'home_controller.dart';
import 'widgets/home_list_view.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: TabBar(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            labelColor: AppColors.darkGray,
            labelStyle: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),

            unselectedLabelColor: AppColors.gray,
            indicatorColor: Theme.of(context).colorScheme.secondary,
            indicatorSize: TabBarIndicatorSize.label,
            indicatorWeight: 3.w,
            indicatorPadding: EdgeInsets.fromLTRB(8.w, 0, 8.w, 5.w),

            tabs: [
              Tab(text: "精选"),
              Tab(text: "女生"),
              Tab(text: "男生"),
              Tab(text: "漫画"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            HomeListView(HomeListType.excellent),
            HomeListView(HomeListType.female),
            HomeListView(HomeListType.male),
            HomeListView(HomeListType.cartoon),
          ],
        ),
      ),
    );
  }
}
