import 'route_names.dart';

enum SocialType { KAKAO, GOOGLE, APPLE, TEST }

extension SocialTypeName on SocialType {
  String get value {
    switch (this) {
      case SocialType.KAKAO:
        return 'KAKAO';
      case SocialType.GOOGLE:
        return 'GOOGLE';
      case SocialType.APPLE:
        return 'APPLE';
      case SocialType.TEST:
        return 'TEST';
    }
  }

  String get accessToken {
    switch (this) {
      case SocialType.KAKAO:
      case SocialType.GOOGLE:
      case SocialType.APPLE:
        return '';
      case SocialType.TEST:
        return 'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJleGl0MTE5MEBuYXZlci5jb20iLCJhdXRoIjoiIiwiZXhwIjoxNjU3MTY0MTc0LCJ1c2VySWQiOiIxMCJ9.BPRUAcR1na2BcjbGSQt32Kj7qK2oZpSqLqKguHV64p7MewoWYrdh-b6XJR48Gv95FRc2drO1hX45kSaBhfagSw';
    }
  }

  String get refreshToken {
    switch (this) {
      case SocialType.KAKAO:
      case SocialType.GOOGLE:
      case SocialType.APPLE:
        return '';
      case SocialType.TEST:
        return 'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJleGl0MTE5MEBuYXZlci5jb20iLCJhdXRoIjoiIiwiZXhwIjoxNjU5NjY5Nzc0LCJ1c2VySWQiOiIxMCJ9.CPrkZEIoraFHxzId4XCVfjcHB1TRHQCKQqlLJsAaTh_jiUMkxVxQulCY6zA6YzTDDrSYrmrufRwcPb1qOP8p7g';
    }
  }
}

enum SignInStep { init ,board, terms, email, emailConfirm, password, finish }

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
    }
  }
}

enum PrefKey {
  fcmToken, accessToken, refreshToken, signInStep
}

extension PrefKeyName on PrefKey {
  String get name{
    switch(this){
      case PrefKey.fcmToken:
        return 'FCM_TOKEN';
      case PrefKey.accessToken:
        return 'ACCESS_TOKEN';
      case PrefKey.refreshToken:
        return 'REFRESH_TOKEN';
      case PrefKey.signInStep:
        return "SIGN_IN_STEP";
    }
  }
}