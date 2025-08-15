import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTheme {
  static ThemeData themeData = ThemeData(
    useMaterial3: false,
    colorScheme: ColorScheme.light(
      primary: Color(0xFF23B38E),
      secondary: Color(0xFF7C968B),
    ),
    appBarTheme: AppBarTheme(
      // toolbarHeight: 44.w,
      // elevation: 0,
      // centerTitle: true,
      // titleTextStyle: TextStyle(
      //   fontSize: 18.sp,
      //   fontWeight: FontWeight.w500,
      //   color: Colors.black,
      // ),
      // iconTheme: IconThemeData(
      //   color: Colors.black,
      // ),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarDividerColor: Colors.transparent,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    ),
    // bottomNavigationBarTheme: BottomNavigationBarThemeData(
    //   elevation: 0,
    //   backgroundColor: Colors.white,
    //   selectedLabelStyle: TextStyle(
    //     fontSize: 14.sp,
    //     fontWeight: FontWeight.bold,
    //     color: Color(0xFF3971F6),
    //   ),
    //   unselectedLabelStyle: TextStyle(
    //     fontSize: 12.sp,
    //     fontWeight: FontWeight.normal,
    //     color: Color(0xFF666666),
    //   ),
    // ),
  );
}
