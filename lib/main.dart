import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shuqi/core/theme/app_theme.dart';
import 'package:shuqi/global.dart';
import 'package:shuqi/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';


Future<void> main() async {
  await Global.init();
  // 显示布局信息
  debugPaintSizeEnabled = false;
  runApp(const ShuQiApp());
}

class ShuQiApp extends StatelessWidget {
  const ShuQiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
      title: '书旗小说',

      theme: AppTheme.themeData,

      // 国际化支持-代理
      locale: Get.deviceLocale,
      // fallbackLocale: Locale('zh'),
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        ScreenUtil.init(context, designSize: Size(375, 812));
        final easyLoading = EasyLoading.init();
        return easyLoading(context, child);
      },
    );
  }
}
