import 'package:flutter/cupertino.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';

class WebsiteController extends GetxController {
  InAppWebViewController? webViewController;

  final InAppWebViewSettings webViewSettings = InAppWebViewSettings(
    transparentBackground: true,
    safeBrowsingEnabled: true,
    isFraudulentWebsiteWarningEnabled: true,
    allowFileAccess: true,
    mediaPlaybackRequiresUserGesture: false,
    allowsInlineMediaPlayback: true,
    useShouldOverrideUrlLoading: true,
    // clearCache: true,
  );

  late URLRequest initRequest;
  late String title;

  @override
  void onInit() {
    // onInit 相当于 initState 会在页面渲染前执行
    var reqData = Get.arguments as Map<String, String>;
    initRequest = URLRequest(url: WebUri(reqData['url']!));
    title = reqData['title'] ?? "";
    super.onInit();
  }

  @override
  void onClose() {
    webViewController?.dispose();
    super.onClose();
  }
}
