import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

import 'website_controller.dart';

class WebsitePage extends GetView<WebsiteController> {
  const WebsitePage({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, __) async {
        // detect Android back button click
        var canGoBack = await controller.webViewController?.canGoBack();
        if (canGoBack != null && canGoBack) {
          controller.webViewController?.goBack();
        } else {
          Get.back();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(controller.title),
          foregroundColor: Colors.black87,
          backgroundColor: Colors.white,
          actions: [
            IconButton(
              icon: Icon(Icons.ios_share),
              onPressed: () {
                SharePlus.instance.share(
                  ShareParams(uri: controller.initRequest.url),
                );
              },
            ),
          ],
        ),
        body: InAppWebView(
          initialUrlRequest: controller.initRequest,
          initialSettings: controller.webViewSettings,
          // 信任证书
          onReceivedServerTrustAuthRequest: (controller, challenge) async {
            return ServerTrustAuthResponse(
              action: ServerTrustAuthResponseAction.PROCEED,
            );
          },
          onWebViewCreated: (InAppWebViewController inAppWebViewController) {
            controller.webViewController = inAppWebViewController;
            // 获取手机号
            // inAppWebViewController.addJavaScriptHandler(
            //   handlerName: 'getPhoneNumber',
            //   callback: (args) {
            //     return '13300000001';
            //   },
            // );
          },
          // 授权
          onPermissionRequest: (controller, request) async {
            return PermissionResponse(action: PermissionResponseAction.GRANT);
          },
          shouldOverrideUrlLoading: (controller, navigationAction) async {
            // 允许加载 URL
            return NavigationActionPolicy.ALLOW;
          },
          onDownloadStartRequest: (controller, req) async {
            // if () {
            //
            // }
            // req.mimeType = 'application/octet-stream';
            // req.suggestedFilename = 'download.zip';
          },
          onProgressChanged: (InAppWebViewController controller, int progress) {
            // 进度progress从0 ~ 100
          },
        ),
      ),
    );
  }
}
