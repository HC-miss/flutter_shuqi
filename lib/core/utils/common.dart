import 'package:flutter/material.dart';

class CommonUtils {
  static hideKeyboard(BuildContext context) {
    FocusScope.of(context).requestFocus(FocusNode());
  }

  static afterLayout(VoidCallback callback) {
    WidgetsBinding.instance.addPostFrameCallback((Duration timeStamp) {
      callback();
    });
  }
}
