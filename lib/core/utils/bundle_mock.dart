import 'dart:async';
import 'package:flutter/services.dart' show rootBundle;
import 'dart:convert';

abstract class BundleMock {
  static Future<dynamic> mock({required String action, Map? params}) async {
    var responseStr = await rootBundle.loadString('mock/$action.json');
    var responseJson = json.decode(responseStr);
    return responseJson['data'];
  }
}