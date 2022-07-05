import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:staika_app/core/constants/test_name.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/30
/// Time: 6:30 오후
class FinishJoinViewBot {
  final WidgetTester tester;
  FinishJoinViewBot(this.tester);



  Future<void> nextTap() async {
    var next = find.byKey(const Key(TestNameKey.nextButton));
    await tester.ensureVisible(next);
    await tester.tap(next);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

}
