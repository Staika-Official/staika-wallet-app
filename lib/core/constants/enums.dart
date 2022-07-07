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
        return 'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJleGl0MTE5MEBuYXZlci5jb20iLCJhdXRoIjoiUk9MRV9VU0VSIiwiZXhwIjoxNjU3MjQ3NDk2LCJ1c2VySWQiOiIxMCJ9.NVOK4xjm_18UkIx8XP1DmyqZfA9WdBVUdbGSWp3NZILobFhbnYuZ6yBg1pE1UMkupOJIwc4q7HZXep1tGYADyA';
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
        return 'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJleGl0MTE5MEBuYXZlci5jb20iLCJhdXRoIjoiIiwiZXhwIjoxNjU5NjY5Nzc0LCJ1c2VySWQiOiIxMCJ9.CPrkZEIoraFHxzId4XCVfjcHB1TRHQCKQqlLJsAaTh_jiUMkxVxQulCY6zA6YzTDDrSYrmrufRwcPb1qOP8p7g';
    }
  }
}

enum SignInStep { init, board, terms, email, emailConfirm, password, finish ,complete}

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

enum PrefKey { fcmToken, accessToken, refreshToken, signInStep, socialType }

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
        return "SIN_IN_STEP";
      case PrefKey.socialType:
        return "SOCIAL_TYPE";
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