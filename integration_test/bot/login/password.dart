import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:staika_app/core/constants/test_name.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/30
/// Time: 6:24 오후
class CreationWalletPasswordViewBot {
  final WidgetTester tester;

  CreationWalletPasswordViewBot(this.tester);

  Future<void> okTap() async {
    var next = find.byKey(const Key(TestNameKey.certifiedButton));
    await tester.tap(next);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> inputPW() async {
    var next = find.byKey(const Key(TestNameKey.pwInput));
    await tester.enterText(next, 'test123!');
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> reInputPW() async {
    var next = find.byKey(const Key(TestNameKey.pwReInput));
    await tester.enterText(next, 'test123!');
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> nextTap() async {
    var next = find.byKey(const Key(TestNameKey.nextButton));
    await tester.tap(next);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }
}
