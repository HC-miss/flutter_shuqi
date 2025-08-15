import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shuqi/data/model/home_model.dart';

class HomeController extends GetxController {
  var pageIndex = 0.obs;
  var modules = <HomeModule>[].obs;
  var carouselInfos = <CarouselInfo>[].obs;

  @override
  void onReady() {
    super.onReady();
  }

  // Future<void> fetchData() async {
  //   try {
  //     late var action;
  //     switch (this.widget.type) {
  //       case HomeListType.excellent:
  //         action = 'home_excellent';
  //         break;
  //       case HomeListType.female:
  //         action = 'home_female';
  //         break;
  //       case HomeListType.male:
  //         action = 'home_male';
  //         break;
  //       case HomeListType.cartoon:
  //         action = 'home_cartoon';
  //         break;
  //       default:
  //         break;
  //     }
  //     var responseJson = await Request.get(action: action);
  //     List moduleData = responseJson['module'];
  //     List<HomeModule> modules = [];
  //     moduleData.forEach((data) {
  //       modules.add(HomeModule.fromJson(data));
  //     });
  //
  //     setState(() {
  //       this.modules = modules;
  //       this.carouselInfos = carouselInfos;
  //     });
  //   } catch (e) {
  //     Toast.show(e.toString());
  //   }
  // }
}
