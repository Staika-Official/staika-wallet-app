import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:staika_app/main_dev.dart' as app;

import 'bot/certified/certified.dart';
import 'bot/event/event.dart';
import 'bot/login/login_main.dart';
import 'bot/main/main.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/29
/// Time: 5:13 오후
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  LoginMainViewBot loginMainViewBot;
  CoinMainViewBot coinMainViewBot;
  EventMainBot eventMainBot;
  CertifiedViewMainBot certifiedViewMainBot;
  group('start-to-end test', () {
    testWidgets(
      '통합 테스트 메인 스타트',
      (WidgetTester tester) async {
        final originalOnError = FlutterError.onError!;
        FlutterError.onError = (FlutterErrorDetails details) {
          // do something like ignoring an exception
          originalOnError(details); // call test framework's error handler
        };
        app.main(isTest: true);
        await tester.pump(const Duration(seconds: 10));
        await tester.pumpAndSettle();

        loginMainViewBot = LoginMainViewBot(tester);
        coinMainViewBot = CoinMainViewBot(tester);
        eventMainBot = EventMainBot(tester);
        certifiedViewMainBot = CertifiedViewMainBot(tester);

        await loginMainViewBot.loginTest();

        await coinMainViewBot.clickTest();
        await coinMainViewBot.backTest();
        // await coinMainViewBot.dragTest(isRight: true);
        // await coinMainViewBot.dragTest(isRight: false);
        // await coinMainViewBot.dragTest(isRight: true);

        // await eventMainBot.eventTest();

        // await certifiedViewMainBot.certifiedTest();

        await tester.pump(const Duration(seconds: 2));
      },
    );
  });
}
