import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:staika_app/core/constants/test_name.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/01
/// Time: 1:36 오후

class EventMainBot {
  final WidgetTester tester;

  final EventViewBot _eventViewBot;
  final EventDetailViewBot _eventDetailViewBot;

  EventMainBot(this.tester)
      : _eventViewBot = EventViewBot(tester),
        _eventDetailViewBot = EventDetailViewBot(tester);

  Future<void> eventTest() async {
    await _eventViewBot.dragTest(isDown: true);
    await _eventViewBot.dragTest(isDown: true);
    await _eventViewBot.dragTest(isDown: false);
    await _eventViewBot.dragTest(isDown: false);

    await _eventViewBot.firstTap();
    await _eventDetailViewBot.backTap();
    await _eventViewBot.secondTap();
    //본인인증 테스트
    await _eventDetailViewBot.certifiedTap();

  }
}

class EventViewBot {
  final WidgetTester tester;

  EventViewBot(this.tester);

  Future<void> firstTap() async {
    var list = tester.widgetList(find.byType(InkWell));
    var firstFind = find.byWidget(list.elementAt(3));
    await tester.ensureVisible(firstFind);
    await tester.tap(firstFind);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> secondTap() async {
    var list = tester.widgetList(find.byType(InkWell));
    var secfind = find.byWidget(list.elementAt(4));
    await tester.ensureVisible(secfind);
    await tester.tap(secfind);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> dragTest({required bool isDown}) async {
    var silder = find.byKey(const Key(TestNameKey.list));

    if (isDown) {
      await tester.fling(silder, const Offset(0, -500), 10000);
      await tester.pumpAndSettle();
    } else {
      await tester.fling(silder, const Offset(0, 500), 10000);
      await tester.pumpAndSettle();
    }
    await tester.pump(const Duration(seconds: 1));
  }
}

class EventDetailViewBot {
  final WidgetTester tester;

  EventDetailViewBot(this.tester);

  Future<void> backTap() async {
    var back = find.byKey(const Key(TestNameKey.backButton));
    await tester.ensureVisible(back);
    await tester.tap(back);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }
  Future<void> nextTap() async {
    var back = find.byKey(const Key(TestNameKey.nextButton));
    await tester.ensureVisible(back);
    await tester.tap(back);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }
  Future<void> inputTap() async {
    var back = find.byKey(const Key(TestNameKey.input));
    await tester.ensureVisible(back);
    await tester.tap(back);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> certifiedTap() async{
    var back = find.byKey(const Key(TestNameKey.certifiedButton));
    await tester.ensureVisible(back);
    await tester.tap(back);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }
}
