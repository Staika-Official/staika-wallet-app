import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/services.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/flavors.dart';

class CreateWalletWebview extends StatelessWidget {
  CreateWalletWebview({super.key});

  @override
  Widget build(BuildContext context) {
    Locale? locale = Get.locale;

    return Scaffold(
      body: InAppWebView(
        initialUrlRequest: URLRequest(
          url: WebUri(
            '${F.webWalletUrl}/terms?hl=${locale?.languageCode == 'ko' ? 'ko-KR' : 'en-US'}&ci=WALLET',
          ),
        ),
        initialSettings: InAppWebViewSettings(
          clearCache: true,
          transparentBackground: false,
          javaScriptEnabled: true,
          supportMultipleWindows: true,
          resourceCustomSchemes: ['intent'],
          underPageBackgroundColor: Colors.white,
          isInspectable: true,
        ),
        gestureRecognizers: Set()..add(Factory<VerticalDragGestureRecognizer>(() => VerticalDragGestureRecognizer())),
        onLoadResourceWithCustomScheme: (controller, url) async {
          await controller.stopLoading();
          return null;
        },
        onWebViewCreated: (InAppWebViewController controller) async {
          if (Platform.isAndroid) await InAppWebViewController.setWebContentsDebuggingEnabled(true);
          controller.addJavaScriptHandler(
            handlerName: 'app',
            callback: (args) async {
              // print arguments coming from the JavaScript side!
              Map result = {};
              final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();

              switch (args[0]) {
                case 'CLOSE_WEBVIEW':
                  if (Get.previousRoute == "" || Get.previousRoute == "/") {
                    _localSaveUseCase.saveSignInStep(step: SignInStep.init);
                    AuthService.to.signInStep.value = SignInStep.init;
                    Get.offAllNamed(Routes.init);
                  } else {
                    Get.back();
                  }

                  break;

                case 'REQUEST_TOKEN':
                  String accessToken = await _localSaveUseCase.loadAccessToken() ?? '';
                  controller.evaluateJavascript(source: "window.setToken('$accessToken')");
                  break;

                case 'COPY_ADDRESS':
                  await Clipboard.setData(ClipboardData(text: args[1]));
                  break;

                case 'CREATION_SUCCESSFUL':
                  _localSaveUseCase.saveSignInStep(step: SignInStep.complete);
                  Get.offAndToNamed(Routes.coinList);
                  break;

                case 'RETRY_LATER':
                  final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
                  localSaveUseCase.removeAllData();
                  AuthService.to.signInStep.value = SignInStep.init;
                  Get.offAllNamed(Routes.init);
                  break;
              }

              return result;
            },
          );
        },
      ),
    );
  }
}
