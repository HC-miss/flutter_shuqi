import 'dart:io';

import 'package:battery_plus/battery_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shuqi/core/values/app_assets.dart';
import 'package:shuqi/core/values/app_colors.dart';

class BatteryView extends StatefulWidget {
  const BatteryView({super.key});

  @override
  State<BatteryView> createState() => _BatteryViewState();
}

class _BatteryViewState extends State<BatteryView> {
  double _batteryLevel = 0;

  @override
  void initState() {
    super.initState();
    _getBatteryLevel();
  }

  void _getBatteryLevel() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      if (!androidInfo.isPhysicalDevice) {
        return;
      }
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      if (!iosInfo.isPhysicalDevice) {
        return;
      }
    }

    Battery battery = Battery();
    int level = await battery.batteryLevel;

    // Be informed when the state (full, charging, discharging) changes
    // battery.onBatteryStateChanged.listen((BatteryState state) {
    //   // Do something with new state
    //   setState(() {
    //     _batteryLevel = level / 100.0;
    //   });
    // });

    setState(() {
      _batteryLevel = level / 100.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 27.w,
      height: 12.h,
      child: Stack(
        children: [
          // 背景图
          Image.asset(AppAssetsImages.readerBattery),
          // 电池电量 用背景填充
          Container(
            color: AppColors.golden,
            margin: EdgeInsets.all(2).w,
            width: 20.w * _batteryLevel,
          ),
        ],
      ),
    );
  }
}
