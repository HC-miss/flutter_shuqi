// import 'package:flutter_easyloading/flutter_easyloading.dart';
// import 'package:shuqi/core/dependency_injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shuqi/core/dependency_injection.dart';
import 'package:timeago/timeago.dart' as timeago;

import 'core/utils/loading.dart';

/// 全局静态数据
class Global {
  /// 初始化 TODO 可通过全局的GetMaterialApp.binds进行初始化
  static Future<void> init() async {
    // 运行初始
    await ScreenUtil.ensureScreenSize();
    // 设备方向
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    // 初始化Loading配置
    Loading();

    // 初始化timeago配置
    timeago.setLocaleMessages('zh', timeago.ZhCnMessages());

    // 依赖注入
    await DependencyInjection.init();
  }
}
