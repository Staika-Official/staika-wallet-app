import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:staika_app/core/constants/test_name.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/30
/// Time: 6:01 오후
class EmailViewBot {
  final WidgetTester tester;

  EmailViewBot(this.tester);

  Future<void> inputEmail() async {
    var input = find.byKey(const Key(TestNameKey.emailInput));
    await tester.ensureVisible(input);
    await tester.enterText(input, 'a@a.com');
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> nextTap() async {
    var next = find.byKey(const Key(TestNameKey.nextButton));
    await tester.ensureVisible(next);
    await tester.tap(next);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }
}

class EmailConfirmViewBot {
  final WidgetTester tester;

  EmailConfirmViewBot(this.tester);

  Future<void> backTap() async {
    var next = find.byKey(const Key(TestNameKey.emailReInput));
    await tester.ensureVisible(next);
    await tester.tap(next);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> reInput() async {
    var email = find.byKey(const Key(TestNameKey.emailInput));
    await tester.ensureVisible(email);
    await tester.enterText(email, 'eztechfin');
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> nextTap() async {
    var next = find.byKey(const Key(TestNameKey.nextButton));
    await tester.ensureVisible(next);
    await tester.tap(next);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }
}
