class Routes {
  static const String coinList = '/coin-list';
  static const String coinDetail = '/coin/:coinName';
  static const String coinSend = '/coin/:coinName/send';
  static const String coinReceive = '/coin/:coinName/receive';
  static const String coinTransactions = '/coin/:coinName/transactions';
  static const String verificationTerm = '/verification/term';
  static const String verificationName = '/verification/name';
  static const String verificationDetail = '/verification/detail';
  static const String verificationMobile = '/verification/mobile';
  static const String verificationCertCode = '/verification/cert-code';
  static const String verificationComplete = '/verification/complete';
  static const String event = '/event';
  static const String preferenceFavourite = '/preference/favourite';
  static const String preferenceNotice = '/preference/notice';
  static const String preferenceFaq = '/preference/faq';
  static const String terms = '/terms/:termName';
  static const String login = '/login';
  static const String joinOnboard = '/join/onboard';
  static const String walletPassword = '/password';
}
