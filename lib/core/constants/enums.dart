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

enum SignInStep { init, board, terms, password, finish, complete }

extension SignInStepName on SignInStep {
  String get name {
    switch (this) {
      case SignInStep.board:
        return Routes.joinOnboard;
      case SignInStep.terms:
        return Routes.joinTerms;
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

enum HiveKey { password, publicKey, secretKey, uuid, localeLanguageCode }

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
    }
  }
}

enum NetWorkState { idle, loading, completion, error }

enum LoginStatus {
  created,
  success,
  successButNotWallet,
  failed,
  terminationRequested,
  terminationCompleted,
  alreadyConnectedDevice,
}

enum FeeState { available, notExist, notAvailable, unknown }

enum ErrorViewType { normal, confirm }

enum TokenType { sol, ezt, stik }

enum Currency { krw, usd }

enum TransactionType { inbound, incoming, outbound, outing, fee, unknown, error }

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
      case TransactionType.unknown:
        return "UNKNOWN";
      case TransactionType.incoming:
        return Lang.current.transaction_type_in_progress;
      case TransactionType.outing:
        return Lang.current.transaction_type_in_progress;
      case TransactionType.error:
        return Lang.current.transaction_type_failure;
    }
  }

  String get imagePath {
    switch (this) {
      case TransactionType.inbound:
      case TransactionType.incoming:
        return "assets/images/wallet_detail_list_recive.png";
      case TransactionType.outbound:
      case TransactionType.outing:
        return "assets/images/wallet_detail_list_send.png";
      case TransactionType.fee:
        return "assets/images/ic_commission.png";
      case TransactionType.unknown:
      case TransactionType.error:
        return "assets/images/ic_commission.png";
    }
  }
}

extension TokenName on TokenType {
  String get tokenName {
    switch (this) {
      case TokenType.sol:
        return "SOL";
      case TokenType.ezt:
        return "EZT";
      case TokenType.stik:
        return "STIK";
    }
  }
}

extension FeeStateName on FeeState {
  String get stateName {
    switch (this) {
      case FeeState.available:
        return "AVAILABLE";
      case FeeState.notExist:
        return "NOT_EXIST";
      case FeeState.notAvailable:
        return "NOT_AVAILABLE";
      case FeeState.unknown:
        return "UNKNOWN";
    }
  }

  String get description {
    switch (this) {
      case FeeState.available:
        return Lang.current.valid_account;
      case FeeState.notExist:
        return Lang.current.no_account_fee_desc;
      case FeeState.notAvailable:
        return Lang.current.token_address_invalid_desc;
      case FeeState.unknown:
        return "UNKNOWN";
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
