import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/30
/// Time: 10:30 오전
class OnboardBot {
  final WidgetTester tester;

  OnboardBot(this.tester);

  Future<void> skipTap() async {
    var skip = find.byKey(const Key('skip'));
    await tester.ensureVisible(skip);
    await tester.tap(skip);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> nextTap() async {
    var btn = find.byKey(const Key('next'));
    await tester.ensureVisible(btn);
    await tester.tap(btn);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> dragTest({required bool isRight}) async {
    var silder = find.byKey(const Key('Slider'));
    await tester.ensureVisible(silder);

    if (isRight) {
      await tester.drag(silder, const Offset(-700, 0));
      await tester.pumpAndSettle();
    } else {
      await tester.drag(silder, const Offset(700, 0));
      await tester.pumpAndSettle();
    }
    await tester.pump(const Duration(seconds: 1));
  }
}
