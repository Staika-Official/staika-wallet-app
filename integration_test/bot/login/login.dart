import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:staika_app/core/constants/test_name.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/29
/// Time: 5:18 오후
class LoginViewBot {
  final WidgetTester tester;

  LoginViewBot(this.tester);

  Future<void> kakaoTest() async {
    var btn = find.byKey(const Key(TestNameKey.kakaoLogin));

    await tester.ensureVisible(btn);
    await tester.tap(btn);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 2));
  }

  Future<void> googleTest() async {
    var btn = find.byKey(const Key(TestNameKey.googleLogin));
    await tester.ensureVisible(btn);
    await tester.tap(btn);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 2));
  }

  Future<void> joinOnboardTest() async {
    var btn = find.byKey(const Key(TestNameKey.skipOnboard));
    await tester.tap(btn);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 2));
  }
}
