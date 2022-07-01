import 'package:flutter_test/flutter_test.dart';

import 'email.dart';
import 'jon_finish.dart';
import 'login.dart';
import 'onboard.dart';
import 'password.dart';
import 'term.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/01
/// Time: 10:06 오전
class LoginMainViewBot {
  final WidgetTester tester;
  LoginViewBot login;
  OnboardBot onBoardBot;
  TermBot termBot;
  EmailViewBot emailViewBot;
  EmailConfirmViewBot emailConfirmViewBot;
  CreationWalletPasswordViewBot passwordViewBot;
  FinishJoinViewBot finishJoinViewBot;

  LoginMainViewBot(this.tester) :
    login = LoginViewBot(tester),
    onBoardBot = OnboardBot(tester),
    termBot = TermBot(tester),
    emailViewBot = EmailViewBot(tester),
    emailConfirmViewBot = EmailConfirmViewBot(tester),
    passwordViewBot = CreationWalletPasswordViewBot(tester),
    finishJoinViewBot = FinishJoinViewBot(tester);

  Future<void> loginTest() async {

    ///카카오 로그인
    await login.joinOnboardTest();

    ///드래그 테스트
    await onBoardBot.dragTest(isRight: true);
    await onBoardBot.dragTest(isRight: true);

    await onBoardBot.dragTest(isRight: false);
    await onBoardBot.dragTest(isRight: false);

    ///스킵 버튼 테스트
    await onBoardBot.skipTap();

    ///다음 버튼 테스트
    await onBoardBot.nextTap();

    ///올체크 테스트
    await termBot.onCheckAll();
    await termBot.onCheckAll();

    ///각기 체크 테스트
    await termBot.checkTap();

    ///다음 버튼 테스트
    await termBot.nextTap();

    ///이메일 형식 테스트
    await emailViewBot.inputEmail();

    ///이메일 넥스트 테스트
    await emailViewBot.nextTap();

    await emailConfirmViewBot.backTap();
    await emailViewBot.nextTap();
    await emailConfirmViewBot.reInput();
    await emailConfirmViewBot.nextTap();

    await passwordViewBot.okTap();

    await passwordViewBot.inputPW();
    await passwordViewBot.reInputPW();
    await passwordViewBot.nextTap();

    await finishJoinViewBot.nextTap();

  }
}