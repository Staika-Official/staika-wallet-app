import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/29
/// Time: 5:18 오후
class LoginViewBot {
  final WidgetTester tester;

  LoginViewBot(this.tester);

  Future<void> kakaoTest() async {
    var btn = find.byKey(const Key('kakao'));

    await tester.ensureVisible(btn);
    await tester.tap(btn);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 2));
  }

  Future<void> googleTest() async {
    var btn = find.byKey(const Key('google'));
    await tester.ensureVisible(btn);
    await tester.tap(btn);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 2));
  }

  Future<void> joinOnboardTest() async {
    var btn = find.byKey(const Key('Onboard'));
    await tester.tap(btn);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 2));
  }
}
