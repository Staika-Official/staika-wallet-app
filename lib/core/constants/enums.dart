import 'package:staika_app/presentation/l10n/l10n.dart';

import 'route_names.dart';

enum SocialType { empty, google, apple, test }

extension SocialTypeName on SocialType {
  String get name {
    switch (this) {
      case SocialType.google:
        return 'GOOGLE';
      case SocialType.apple:
        return 'APPLE';
      case SocialType.test:
        return 'TEST';
      case SocialType.empty:
        return 'EMPTY';
    }
  }

  String get accessToken {
    switch (this) {
      case SocialType.empty:
      case SocialType.google:
      case SocialType.apple:
        return '';
      case SocialType.test:
        return 'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJleGl0MTE5MEBlenRlY2hmaW4uY28ua3IiLCJhdXRoIjoiUk9MRV9VU0VSIiwiZXhwIjoxNjU3MjY5MDc1LCJ1c2VySWQiOiI5In0.Ns-r8LGKQ3_JtdaYoy_9U4e0gCsj-Ogtr-LGlLBKhqOiRJFozgaIWXq05OmwpdsGwz5tD-cJrL1MyIlbD4bxOA';
    }
  }

  String get refreshToken {
    switch (this) {
      case SocialType.empty:
      case SocialType.google:
      case SocialType.apple:
        return '';
      case SocialType.test:
        return 'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJleGl0MTE5MEBlenRlY2hmaW4uY28ua3IiLCJhdXRoIjoiUk9MRV9VU0VSIiwiZXhwIjoxNjU5Nzc0Njc1LCJ1c2VySWQiOiI5In0.eDRog8hQEpDROTf2MHWDjx_xgwxaQRUCgRcbQZk-tuYhvarU0vGgegfv2KnW34rI2wI9TJwXNrg2-2sPXxR77Q';
    }
  }
}

enum SignInStep { init, board, terms, password, finish, keyVerification, complete }

extension SignInStepName on SignInStep {
  String get name {
    switch (this) {
      case SignInStep.board:
        return Routes.joinOnboard;
      case SignInStep.terms:
        return Routes.webWallet;
      case SignInStep.password:
        return Routes.webWallet;
      case SignInStep.finish:
        return Routes.joinFinish;
      case SignInStep.init:
        return Routes.init;
      case SignInStep.keyVerification:
        return Routes.verificationSecretKey;
      case SignInStep.complete:
        return Routes.coinList;
    }
  }
}

enum PrefKey {
  fcmToken,
  accessToken,
  refreshToken,
  signInStep,
  socialType,
  nickname,
  profileImage,
  uaaId,
  email,
  provider,
  certified,
  currency,
  permissionCamera,
}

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
      case PrefKey.profileImage:
        return "PROFILE_IMAGE";
      case PrefKey.email:
        return 'EMAIL';
      case PrefKey.provider:
        return 'PROVIDER';
      case PrefKey.certified:
        return 'CERTIFIED';
      case PrefKey.currency:
        return 'CURRENCY';
      case PrefKey.permissionCamera:
        return 'PERMISSION_CAMERA';
    }
  }
}

enum HiveKey { password, publicKey, secretKey, uuid, localeLanguageCode, rpcRequestTime }

extension HiveKeyName on HiveKey {
  String get name {
    switch (this) {
      case HiveKey.password:
        return "password";
      case HiveKey.publicKey:
        return "publicKey";
      case HiveKey.secretKey:
        return "secretKey";
      case HiveKey.uuid:
        return "uuid";
      case HiveKey.localeLanguageCode:
        return "localeLanguageCode";
      case HiveKey.rpcRequestTime:
        return "rpcRequestTime";
    }
  }
}

enum NetWorkState { idle, loading, completion, error }

enum LoginStatus {
  created,
  success,
  successButNoWallet,
  walletNeedToBeVerified,
  failed,
  terminationRequested,
  terminationCompleted,
  alreadyConnectedDevice,
  joinInProgress,
  missingEmailParameter,
}

enum ErrorViewType { normal, confirm }

enum TokenType { sol, stik }

enum Currency { usd, krw }

enum TransactionType { inbound, outbound, fee, mint, burn, unknown }

enum WhereFromSelectMemberType { none, memberSearch, recent, favorite, address }

enum Nationality { local, foreigner, none }

enum Gender { male, female, none }

enum MobileCompany { sk, kt, lg, skCheap, ktCheap, lgCheap }

extension TransactionName on TransactionType {
  String get text {
    switch (this) {
      case TransactionType.inbound:
        return Lang.current.receive;
      case TransactionType.outbound:
        return Lang.current.send;
      case TransactionType.fee:
        return Lang.current.transaction_type_fee;
      case TransactionType.mint:
        return Lang.current.mint;
      case TransactionType.burn:
        return Lang.current.burn;
      case TransactionType.unknown:
        return Lang.current.unknown;
    }
  }

  String get imagePath {
    switch (this) {
      case TransactionType.inbound:
        return "assets/images/icons/wallet_detail_list_receive.svg";
      case TransactionType.outbound:
        return "assets/images/icons/wallet_detail_list_send.svg";
      case TransactionType.fee:
        return "assets/images/ic_commission.png";
      case TransactionType.mint:
        return "assets/images/icons/wallet_detail_list_mint.svg";
      case TransactionType.burn:
        return "assets/images/icons/wallet_detail_list_burn.svg";
      case TransactionType.unknown:
        return "assets/images/icons/wallet_detail_list_burn.svg";
    }
  }
}

extension TokenName on TokenType {
  String get tokenName {
    switch (this) {
      case TokenType.sol:
        return "SOL";
      case TokenType.stik:
        return "STIK";
    }
  }
}

extension GenderName on Gender {
  String get genderValue {
    switch (this) {
      case Gender.male:
        return 'MALE';
      case Gender.female:
        return 'FEMALE';
      case Gender.none:
        return '';
    }
  }
}

extension NationalityName on Nationality {
  bool get isForeigner {
    switch (this) {
      case Nationality.local:
      case Nationality.none:
        return false;
      case Nationality.foreigner:
        return true;
    }
  }
}

extension MobileCompanyName on MobileCompany {
  String get mobileCompanyName {
    switch (this) {
      case MobileCompany.sk:
        return 'SKT';
      case MobileCompany.kt:
        return 'KT';
      case MobileCompany.lg:
        return 'LG U+';
      case MobileCompany.skCheap:
        return 'SKT 알뜰폰';
      case MobileCompany.ktCheap:
        return 'KT 알뜰폰';
      case MobileCompany.lgCheap:
        return 'LG U+ 알뜰폰';
    }
  }
}

extension MobileCompanyCode on MobileCompany {
  String get code {
    switch (this) {
      case MobileCompany.sk:
        return 'SK';
      case MobileCompany.kt:
        return 'KT';
      case MobileCompany.lg:
        return 'LG';
      case MobileCompany.skCheap:
        return 'SK_CHEAP';
      case MobileCompany.ktCheap:
        return 'KT_CHEAP';
      case MobileCompany.lgCheap:
        return 'LG_CHEAP';
    }
  }
}

enum RoundType {
  round,
  ceil,
  floor,
}
