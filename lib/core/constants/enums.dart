import 'package:staika_app/core/constants/response_status.dart';

import 'route_names.dart';

enum SocialType { EMPTY, KAKAO, GOOGLE, APPLE, TEST }

extension SocialTypeName on SocialType {
  String get name {
    switch (this) {
      case SocialType.KAKAO:
        return 'KAKAO';
      case SocialType.GOOGLE:
        return 'GOOGLE';
      case SocialType.APPLE:
        return 'APPLE';
      case SocialType.TEST:
        return 'TEST';
      case SocialType.EMPTY:
        return 'EMPTY';
    }
  }

  String get accessToken {
    switch (this) {
      case SocialType.EMPTY:
      case SocialType.KAKAO:
      case SocialType.GOOGLE:
      case SocialType.APPLE:
        return '';
      case SocialType.TEST:
        return 'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJleGl0MTE5MEBlenRlY2hmaW4uY28ua3IiLCJhdXRoIjoiUk9MRV9VU0VSIiwiZXhwIjoxNjU3MjY5MDc1LCJ1c2VySWQiOiI5In0.Ns-r8LGKQ3_JtdaYoy_9U4e0gCsj-Ogtr-LGlLBKhqOiRJFozgaIWXq05OmwpdsGwz5tD-cJrL1MyIlbD4bxOA';
    }
  }

  String get refreshToken {
    switch (this) {
      case SocialType.EMPTY:
      case SocialType.KAKAO:
      case SocialType.GOOGLE:
      case SocialType.APPLE:
        return '';
      case SocialType.TEST:
        return 'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJleGl0MTE5MEBlenRlY2hmaW4uY28ua3IiLCJhdXRoIjoiUk9MRV9VU0VSIiwiZXhwIjoxNjU5Nzc0Njc1LCJ1c2VySWQiOiI5In0.eDRog8hQEpDROTf2MHWDjx_xgwxaQRUCgRcbQZk-tuYhvarU0vGgegfv2KnW34rI2wI9TJwXNrg2-2sPXxR77Q';
    }
  }
}

enum SignInStep { init, board, terms, email, emailConfirm, password, finish, complete }

extension SignInStepName on SignInStep {
  String get name {
    switch (this) {
      case SignInStep.board:
        return Routes.joinOnboard;
      case SignInStep.terms:
        return Routes.joinTerms;
      case SignInStep.email:
        return Routes.joinVerificationEmail;
      case SignInStep.emailConfirm:
        return Routes.joinVerificationEmailConfirm;
      case SignInStep.password:
        return Routes.joinCreationWalletPassword;
      case SignInStep.finish:
        return Routes.joinFinish;
      case SignInStep.init:
        return Routes.init;
      case SignInStep.complete:
        return Routes.coinList;
    }
  }
}

enum PrefKey { fcmToken, accessToken, refreshToken, signInStep, socialType, nickname, uaaId, email, provider, certified }

extension PrefKeyName on PrefKey {
  String get name {
    switch (this) {
      case PrefKey.fcmToken:
        return 'FCM_TOKEN';
      case PrefKey.accessToken:
        return 'ACCESS_TOKEN';
      case PrefKey.refreshToken:
        return 'REFRESH_TOKEN';
      case PrefKey.signInStep:
        return "SIGN_IN_STEP";
      case PrefKey.socialType:
        return "SOCIAL_TYPE";
      case PrefKey.uaaId:
        return "UAA_ID";
      case PrefKey.nickname:
        return "NICKNAME";
      case PrefKey.email:
        return 'EMAIL';
      case PrefKey.provider:
        return 'PROVIDER';
      case PrefKey.certified:
        return 'CERTIFIED';
    }
  }
}

enum HiveKey { password, publicKey, secretKey }

extension HiveKeyName on HiveKey {
  String get name {
    switch (this) {
      case HiveKey.password:
        return "password";
      case HiveKey.publicKey:
        return "publicKey";
      case HiveKey.secretKey:
        return "secretKey";
    }
  }
}

enum LoginStatus { created, success, successButFakeEmail, failed }
