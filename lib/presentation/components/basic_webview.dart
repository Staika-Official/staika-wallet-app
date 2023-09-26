import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';

class BasicWebView extends BaseViewWidget {
  BasicWebView({Key? key}) : super(key: key, useDefaultContainer: true);

  @override
  Widget buildChildWidget(GetxController? controller) {
    return InAppWebView(
      initialUrlRequest: URLRequest(url: WebUri(Get.arguments['url'])),
      initialSettings: InAppWebViewSettings(
        javaScriptEnabled: true,
      ),
      onLoadStop: (controller, url) {
        dismissProgressBarUI();
      },
      onWebViewCreated: (controller) {
        showProgressBarUI();
      },
    );
  }
}
