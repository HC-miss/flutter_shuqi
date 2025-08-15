import 'dart:ui' show window;

import 'package:flutter/material.dart';

class Screen {
  static double navigationBarHeight(BuildContext context) {
    // MediaQueryData.fromView 静态获取 MediaQuery动态获取
    MediaQueryData mediaQuery = MediaQueryData.fromView(View.of(context));
    return mediaQuery.padding.top + kToolbarHeight;
  }

  static double topSafeHeight(BuildContext context) {
    MediaQueryData mediaQuery = MediaQueryData.fromView(View.of(context));
    return mediaQuery.padding.top;
  }

  static MediaQueryData of(BuildContext context) {
    return MediaQueryData.fromView(View.of(context));
  }

  static double height(BuildContext context) {
    MediaQueryData mediaQuery = MediaQueryData.fromView(View.of(context));
    return mediaQuery.size.height;
  }

  // static double get scale {
  //   MediaQueryData mediaQuery = MediaQueryData.fromWindow(ui.window);
  //   return mediaQuery.devicePixelRatio;
  // }
  //
  // static double get textScaleFactor {
  //   MediaQueryData mediaQuery = MediaQueryData.fromWindow(ui.window);
  //   return mediaQuery.textScaleFactor;
  // }
  //
  //

  static double get bottomSafeHeight {
    MediaQueryData mediaQuery = MediaQueryData.fromView(window);
    return mediaQuery.padding.bottom;
  }
}
