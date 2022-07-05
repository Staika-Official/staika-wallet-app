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

  Future<void> onCheckAll() async{
    var all = find.byKey(const Key(TestNameKey.checkAllButton));
    await tester.tap(all);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }
  Future<void> checkTap() async{
   var p =  find.ancestor(of: find.textContaining('개인정보'), matching:  find.byType(ListTile),);
   await tester.tap(p);
   await tester.pumpAndSettle();
   await tester.pump(const Duration(seconds: 1));

   var a =  find.ancestor(of: find.textContaining('고유식별보호'), matching:  find.byType(ListTile),);
   await tester.tap(a);
   await tester.pumpAndSettle();
   await tester.pump(const Duration(seconds: 1));

   var t =  find.ancestor(of: find.textContaining('통신사'), matching:  find.byType(ListTile),);
   await tester.tap(t);
   await tester.pumpAndSettle();
   await tester.pump(const Duration(seconds: 1));

   var s =  find.ancestor(of: find.textContaining('서비스'), matching:  find.byType(ListTile),);
   await tester.tap(s);
   await tester.pumpAndSettle();
   await tester.pump(const Duration(seconds: 1));
  }

  Future<void> nextTap() async{
    var next = find.byKey(const Key(TestNameKey.nextButton));
    await tester.tap(next);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }
}