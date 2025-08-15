import 'package:get/get.dart';
import 'package:shuqi/modules/login/login_binding.dart';
import 'package:shuqi/modules/login/login_page.dart';
import 'package:shuqi/modules/main/main_page.dart';
import 'package:shuqi/modules/novel_detail/novel_detail_binding.dart';
import 'package:shuqi/modules/novel_detail/novel_detail_page.dart';
import 'package:shuqi/modules/reader/reader_binding.dart';
import 'package:shuqi/modules/reader/reader_page.dart';
import 'package:shuqi/modules/setting/setting_binding.dart';
import 'package:shuqi/modules/setting/setting_page.dart';
import 'package:shuqi/modules/website/website_binding.dart';
import 'package:shuqi/modules/website/website_page.dart';

import '../modules/main/main_binding.dart';

part 'app_routes.dart';

abstract class AppPages {
  static const initial = AppRoutes.mainPage;

  static final routes = <GetPage>[
    // main
    GetPage(
      name: AppRoutes.mainPage,
      page: () => const MainPage(),
      bindings: [MainBinding()],
    ),
    // 小说详情页面
    GetPage(
      name: AppRoutes.novelDetailPage,
      page: () => const NovelDetailPage(),
      binding: NovelDetailBinding(),
    ),
    // 登录页面
    GetPage(
      name: AppRoutes.loginPage,
      page: () => const LoginPage(),
      binding: LoginBinding(),
    ),
    // webview页面
    GetPage(
      name: AppRoutes.websitePage,
      page: () => const WebsitePage(),
      binding: WebsiteBinding(),
    ),
    // setting页面
    GetPage(
      name: AppRoutes.settingPage,
      page: () => const SettingPage(),
      binding: SettingBinding(),
    ),
    // 阅读页面
    GetPage(
      name: AppRoutes.readerPage,
      page: () => const ReaderPage(),
      binding: ReaderBinding(),
    ),
  ];
}
