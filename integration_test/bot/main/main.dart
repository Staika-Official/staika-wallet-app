import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:staika_app/core/constants/test_name.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/30
/// Time: 6:50 오후
class CoinMainViewBot {
  final WidgetTester tester;

  CoinMainViewBot(this.tester);

  Future<void> dragTest({required bool isRight}) async {
    var silder = find.byKey(const Key(TestNameKey.tapView));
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

  Future<void> clickTest() async {
    var list = tester.widgetList(find.byType(ListTile));
    var item = find.byWidget(list.elementAt(0));
    await tester.tap(item);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> backTest() async {
    var item = find.byKey(const Key(TestNameKey.backButton));
    await tester.tap(item);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }
}
