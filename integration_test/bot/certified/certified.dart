import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:staika_app/core/constants/test_name.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/01
/// Time: 2:27 오후
class CertifiedViewMainBot {
  final WidgetTester tester;
  final CertifiedViewBot _certifiedViewBot;
  final InfoNameViewBot _infoNameViewBot;
  final VerificationDetailViewBot _verificationDetailViewBot;
  final VerificationMobileViewBot _verificationMobileViewBot;
  final VerificationCertCodeViewBot _verificationCertCodeViewBot;

  CertifiedViewMainBot(this.tester)
      : _certifiedViewBot = CertifiedViewBot(tester),
        _infoNameViewBot = InfoNameViewBot(tester),
        _verificationDetailViewBot = VerificationDetailViewBot(tester),
        _verificationMobileViewBot = VerificationMobileViewBot(tester),
        _verificationCertCodeViewBot = VerificationCertCodeViewBot(tester);

  Future<void> certifiedTest() async {
    await _certifiedViewBot.allCheckTest();
    await _certifiedViewBot.allCheckTest();
    await _certifiedViewBot.checkTap();
    await _certifiedViewBot.nextTest();

    await _infoNameViewBot.nameInputTest();
    await _infoNameViewBot.nextTest();

    await _verificationDetailViewBot.femaleTabTest();
    await _verificationDetailViewBot.manTabTest();
    await _verificationDetailViewBot.birthdayInputTest();

    await _verificationMobileViewBot.mobileTabTest();
    await _verificationMobileViewBot.sktTabTest();
    await _verificationMobileViewBot.numberInputTest();
    // await _verificationMobileViewBot.certifiedTabTest();
    await tester.pump(const Duration(seconds: 2));
    await _verificationCertCodeViewBot.codeInputTest();
    await _verificationCertCodeViewBot.nextTabTest();
  }
}

class CertifiedViewBot {
  final WidgetTester tester;

  CertifiedViewBot(this.tester);

  Future<void> allCheckTest() async {
    var checkAll = find.byKey(const Key(TestNameKey.checkAllButton));
    await tester.tap(checkAll);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> checkTap() async {
    var p = find.ancestor(
      of: find.textContaining('개인정보'),
      matching: find.byType(ListTile),
    );
    await tester.tap(p);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));

    var a = find.ancestor(
      of: find.textContaining('고유식별보호'),
      matching: find.byType(ListTile),
    );
    await tester.tap(a);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));

    var t = find.ancestor(
      of: find.textContaining('통신사'),
      matching: find.byType(ListTile),
    );
    await tester.tap(t);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));

    var s = find.ancestor(
      of: find.textContaining('서비스'),
      matching: find.byType(ListTile),
    );
    await tester.tap(s);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> nextTest() async {
    var checkAll = find.byKey(const Key(TestNameKey.nextButton));
    await tester.tap(checkAll);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }
}

class InfoNameViewBot {
  final WidgetTester tester;

  InfoNameViewBot(this.tester);

  Future<void> nameInputTest() async {
    var checkAll = find.byKey(const Key(TestNameKey.input));
    await tester.enterText(checkAll, 'Test input');
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> nextTest() async {
    var checkAll = find.byKey(const Key(TestNameKey.nextButton));
    await tester.tap(checkAll);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }
}

class VerificationDetailViewBot {
  final WidgetTester tester;

  VerificationDetailViewBot(this.tester);

  Future<void> birthdayInputTest() async {
    var checkAll = find.byKey(const Key(TestNameKey.birthdayInput));
    await tester.enterText(checkAll, '20200101');
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> manTabTest() async {
    var man = find.byKey(const Key(TestNameKey.manButton));
    await tester.tap(man);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> femaleTabTest() async {
    var female = find.byKey(const Key(TestNameKey.femaleButton));
    await tester.tap(female);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }
}

class VerificationMobileViewBot {
  final WidgetTester tester;

  VerificationMobileViewBot(this.tester);

  Future<void> sktTabTest() async {
    var skt = find.text('SKT');

    await tester.tap(skt);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> mobileTabTest() async {
    var mobile = find.byKey(const Key(TestNameKey.MobileButton));
    await tester.tap(mobile);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> numberInputTest() async {
    var checkAll = find.byKey(const Key(TestNameKey.input));
    await tester.enterText(checkAll, '01012341234');
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> certifiedTabTest() async {
    var certified = find.byKey(const Key(TestNameKey.certifiedButton));
    await tester.tap(certified);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }
}

class VerificationCertCodeViewBot {
  final WidgetTester tester;

  VerificationCertCodeViewBot(this.tester);

  Future<void> codeInputTest() async {
    var input = find.byKey(const Key(TestNameKey.input));
    await tester.enterText(input, '123456');
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> nextTabTest() async {
    var next = find.byKey(const Key(TestNameKey.nextButton));
    await tester.tap(next);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
  }
}
