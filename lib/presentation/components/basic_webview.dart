import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:webview_flutter/webview_flutter.dart';

class BasicWebView extends BaseViewWidget{
  BasicWebView({Key? key}) : super(key: key, useDefaultContainer: true);

  @override
  Widget buildChildWidget(GetxController? controller) {
    return WebView(
      initialUrl: Get.arguments['url'],
      javascriptMode: JavascriptMode.unrestricted,
      onPageFinished: (url) {
        dismissProgressBarUI();
      },
      onWebViewCreated: (controller) {
        showProgressBarUI();
      },
    );
  }
}
