import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class Terms extends StatelessWidget {
  const Terms({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String termName = Get.arguments['termName'];

    final Completer<WebViewController> controller = Completer<WebViewController>();

    Future<void> _onNavigationDelegateExample(WebViewController controller, BuildContext context) async {
      final String contentBase64 = base64Encode(const Utf8Encoder().convert(termExample));
      await controller.loadUrl('data:text/html;base64,$contentBase64');
    }

    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: const SizedBox(
            width: 25,
            height: 25,
            child: Icon(
              Icons.arrow_back,
              size: 16,
              color: Color(0xff1f1f1f),
            ),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: WebView(
        debuggingEnabled: true,
        initialUrl: "https://ezhigh.co.kr?termCode=$termName",
        zoomEnabled: false,
        javascriptMode: JavascriptMode.unrestricted,
        gestureNavigationEnabled: false,
        onWebViewCreated: (WebViewController webViewController) {
          controller.complete(webViewController);
          _onNavigationDelegateExample(webViewController, context);
        },
      ),
    );
  }
}

const String termExample = '''
<!DOCTYPE html><html>
<head>
<meta charset="utf-8">
<title>TermExample</title>
</head>
<body>
<h1>
약관 예제 페이지
</h1>
<p id="termName"></p>
<script>
(function() {
document.getElementById('termName').textContent = ""
})()
</script>
</body>
</html>
''';
