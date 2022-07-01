import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:staika_app/main_dev.dart' as app;

import 'bot/login/login_main.dart';
import 'bot/main.dart';




/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/29
/// Time: 5:13 오후
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  LoginMainViewBot loginMainViewBot;
  CoinMainViewBot coinMainViewBot;
  group('end-to-end test', () {
    testWidgets(
      '통합 테스트',
      (WidgetTester tester) async {
        app.main(isTest: true);
        await tester.pump(const Duration(seconds: 10));
        await tester.pumpAndSettle();

        loginMainViewBot = LoginMainViewBot(tester);
        coinMainViewBot = CoinMainViewBot(tester);

        await  loginMainViewBot.loginTest();

        await coinMainViewBot.dragTest(isRight: true);
        await coinMainViewBot.dragTest(isRight: false);
        await tester.pump(const Duration(seconds: 2));
      },
    );
  });
}
