import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:staika_app/core/constants/test_name.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/30
/// Time: 3:25 오후
///
class TermBot {
  final WidgetTester tester;
  TermBot(this.tester);

  Future<void> onCheckAll() async {
    var all = find.byKey(const Key(TestNameKey.checkAllButton));
    await tester.tap(all);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> checkTap() async {
    var list = tester.widgetList(find.byType(InkWell));
    var findItem = find.byWidget(list.elementAt(2));

    await tester.tap(findItem);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));

    findItem = find.byWidget(list.elementAt(4));
    await tester.tap(findItem);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));

    findItem = find.byWidget(list.elementAt(6));
    await tester.tap(findItem);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));

    findItem = find.byWidget(list.elementAt(8));
    await tester.tap(findItem);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));

    // await tester.tap(findItem);
    // await tester.pumpAndSettle();
    // await tester.pump(const Duration(seconds: 1));
  }

  Future<void> nextTap() async {
    var next = find.byKey(const Key(TestNameKey.nextButton));
    await tester.tap(next);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }
}
