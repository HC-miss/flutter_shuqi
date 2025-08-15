import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:shuqi/core/utils/bundle_mock.dart';
import 'package:shuqi/data/model/home_model.dart';
import 'package:shuqi/modules/main/home/widgets/home_menu.dart';

import 'home_banner.dart';
import 'novel_first_hybird_card.dart';
import 'novel_four_grid_view.dart';
import 'novel_normal_card.dart';
import 'novel_second_hybird_card.dart';

enum HomeListType { excellent, male, female, cartoon }

class HomeListView extends StatefulWidget {
  final HomeListType type;

  const HomeListView(this.type, {super.key});

  @override
  State<HomeListView> createState() => _HomeListViewState();
}

class _HomeListViewState extends State<HomeListView>
    with AutomaticKeepAliveClientMixin {
  List<HomeModule> modules = [];

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  bool get wantKeepAlive => true;

  Future<void> fetchData() async {
    try {
      late String action;
      switch (widget.type) {
        case HomeListType.excellent:
          action = 'home_excellent';
          break;
        case HomeListType.female:
          action = 'home_female';
          break;
        case HomeListType.male:
          action = 'home_male';
          break;
        case HomeListType.cartoon:
          action = 'home_cartoon';
          break;
      }
      var responseJson = await BundleMock.mock(action: action);
      List moduleData = responseJson['module'];
      List<HomeModule> modules = [];
      for (var data in moduleData) {
        modules.add(HomeModule.fromJson(data));
      }

      setState(() {
        this.modules = modules;
      });
    } catch (e) {
      EasyLoading.showError(e.toString());
    }
  }

  Widget _buildCardWithInfo(HomeModule module) {
    Widget? card;

    switch (module.style) {
      case 1:
        card = NovelFourGridView(module);
        break;
      case 2:
        card = NovelSecondHybridCard(module);
        break;
      case 3:
        card = NovelFirstHybridCard(module);
        break;
      case 4:
        card = NovelNormalCard(module);
        break;
    }

    return card ?? SizedBox();
  }

  Widget buildModule(BuildContext context, HomeModule module) {
    if (module.carousels != null) {
      return HomeBanner(carouselInfos: module.carousels!);
    } else if (module.menus != null) {
      return HomeMenu(infos: module.menus!);
    } else if (module.books != null) {
      return _buildCardWithInfo(module);
    }
    return Container();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return RefreshIndicator(
      onRefresh: fetchData,
      child: ListView.builder(
        // padding: EdgeInsets.symmetric(horizontal: 15.w),
        itemCount: modules.length,
        itemBuilder: (context, index) {
          return buildModule(context, modules[index]);
        },
      ),
    );
  }
}
