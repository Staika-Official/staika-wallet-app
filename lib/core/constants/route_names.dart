import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/flavors.dart';
import 'package:staika_app/presentation/components/auth_middleware.dart';
import 'package:staika_app/presentation/components/basic_webview.dart';
import 'package:staika_app/presentation/pages/coin/main/coin_main_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/detail/wallet_detail_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/receive/wallet_receive_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_coin_completion_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_main_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_password_confirm_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_price_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_qr_scan_view.dart';
import 'package:staika_app/presentation/pages/event/event_detail.dart';
import 'package:staika_app/presentation/pages/event/event_invitation.dart';
import 'package:staika_app/presentation/pages/preference/accordion_board.dart';
import 'package:staika_app/presentation/pages/preference/favorite.dart';
import 'package:staika_app/presentation/pages/preference/index.dart';
import 'package:staika_app/presentation/pages/preference/my_page.dart';
import 'package:staika_app/presentation/pages/preference/my_page_edit.dart';
import 'package:staika_app/presentation/pages/preference/notification_alert.dart';
import 'package:staika_app/presentation/pages/preference/select_currency.dart';
import 'package:staika_app/presentation/pages/terms/index.dart';
import 'package:staika_app/presentation/pages/user/join/account_activation.dart';
import 'package:staika_app/presentation/pages/user/join/creation_wallet.dart';
import 'package:staika_app/presentation/pages/user/join/creation_wallet_password.dart';
import 'package:staika_app/presentation/pages/user/join/finish_join.dart';
import 'package:staika_app/presentation/pages/user/join/onboarding.dart';
import 'package:staika_app/presentation/pages/user/join/term.dart';
import 'package:staika_app/presentation/pages/user/join/verification_email.dart';
import 'package:staika_app/presentation/pages/user/join/verification_email_confirm.dart';
import 'package:staika_app/presentation/pages/user/login.dart';
import 'package:staika_app/presentation/pages/user/verification/verification_cert_code.dart';
import 'package:staika_app/presentation/pages/user/verification/verification_complete.dart';
import 'package:staika_app/presentation/pages/user/verification/verification_detail.dart';
import 'package:staika_app/presentation/pages/user/verification/verification_mobile.dart';
import 'package:staika_app/presentation/pages/user/verification/verification_name.dart';
import 'package:staika_app/presentation/pages/user/verification/verification_terms.dart';
import 'package:staika_app/presentation/pages/user/withdrawal/withdraw_account.dart';
import 'package:staika_app/presentation/pages/user/withdrawal/withdraw_complete.dart';

class Routes {
  static const String coinList = '/coin-list';
  static const String coinDetail = '/coin/:coinName';
  static const String coinSend = '/coin/:coinName/send';
  static const String coinQRScan = '/coin/:coinName/send/qrScan';
  static const String coinPrice = '/coin/:coinName/send/price';
  static const String coinPassword = '/coin/:coinName/send/price/password';
  static const String coinCompletion = '/coin/:coinName/send/price/password/coinCompletionView';
  static const String coinReceive = '/coin/:coinName/receive';
  static const String coinTransactions = '/coin/:coinName/transactions';
  static const String verificationTerm = '/verification/term';
  static const String verificationName = '/verification/name';
  static const String verificationDetail = '/verification/detail';
  static const String verificationMobile = '/verification/mobile';
  static const String verificationCertCode = '/verification/cert-code';
  static const String verificationComplete = '/verification/complete';
  static const String event = '/event';
  static const String eventDetail = '/event-detail';
  static const String eventInvitation = '/event-invitation';
  static const String preferences = '/preferences';
  static const String preferenceCurrency = '/preferences/currency';
  static const String preferenceFavourite = '/preferences/favourite';
  static const String preferenceFavouriteTabView = '/preferences/favourite/tab_view';
  static const String preferenceNotificationAlert = '/preferences/notification';
  static const String preferenceBoard = '/preferences/board/:boardType';
  static const String myPage = '/my-page';
  static const String myPageEdit = '/my-page/edit';
  static const String withdrawAccount = '/withdraw';
  static const String withdrawComplete = '/withdraw-complete';
  static const String terms = '/terms/:termType';
  static const String login = '/login';
  static const String init = '/';
  static const String joinOnboard = '/join/onboard';
  static const String joinTerms = '/join/terms';
  static const String joinVerificationEmail = '/join/verification_email';
  static const String joinVerificationEmailConfirm = '/join/verification_email_confirm';
  static const String joinCreationWalletPassword = '/join/creation_wallet_password';
  static const String joinCreationWallet = '/join/creation_wallet';
  static const String joinFinish = '/join/finish_join';
  static const String webView = '/webview';
  static const String accountActivation = '/login/account_activation';

  static List<GetPage> getPageItems = [
    GetPage(
        name: Routes.init,
        middlewares: [AuthMiddleware()],
        page: () => _flavorBanner(
            child: Login(),
            show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.joinCreationWallet, page: () =>  _flavorBanner(child:CreationWallet(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.joinOnboard, page: () => _flavorBanner(child: OnBoarding(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.joinTerms, page: () => _flavorBanner(child:JoinTerm(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.joinVerificationEmail, page: () => _flavorBanner(child:VerificationEmail(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.joinVerificationEmailConfirm, page: () => _flavorBanner(child:VerificationEmailConfirm(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.joinCreationWalletPassword, page: () => _flavorBanner(child:CreationWalletPassword(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.joinFinish, page: () => _flavorBanner(child:FinishJoin(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.coinList, page: () => _flavorBanner(child:const CoinMainView(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.coinDetail, page: () => _flavorBanner(child:WalletDetailView(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.coinSend, page: () => _flavorBanner(child:SendMainView(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.coinQRScan, page: () => _flavorBanner(child:SendQRScanView(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.coinPrice, page: () => _flavorBanner(child:SendPriceView(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.coinReceive, page: () => _flavorBanner(child:WalletReceive(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.coinPassword, page: () => _flavorBanner(child:SendPassWordConfirmView(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.coinCompletion, page: () => _flavorBanner(child:SendCoinCompletionView(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.verificationTerm, page: () => _flavorBanner(child:VerificationTerms(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.verificationName, page: () => _flavorBanner(child:VerificationName(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.verificationDetail, page: () => _flavorBanner(child:VerificationDetail(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.verificationMobile, page: () => _flavorBanner(child:VerificationMobile(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.verificationCertCode, page: () => _flavorBanner(child:VerificationCertCode(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.verificationComplete, page: () => _flavorBanner(child:const VerificationComplete(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.eventDetail, page: () => _flavorBanner(child:const EventDetail(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.eventInvitation, page: () => _flavorBanner(child:const EventInvitation(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.preferences, page: () => _flavorBanner(child:Preferences(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.preferenceCurrency, page: () => _flavorBanner(child:SelectCurrency(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.preferenceFavourite, page: () => _flavorBanner(child:Favourite(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.preferenceBoard, page: () => _flavorBanner(child:AccordionBoard(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.preferenceNotificationAlert, page: () => _flavorBanner(child:NotificationAlert(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.myPage, page: () => _flavorBanner(child:MyPage(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.myPageEdit, page: () => _flavorBanner(child:MyPageEdit(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.withdrawAccount, page: () => _flavorBanner(child:WithdrawAccount(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.withdrawComplete, page: () => _flavorBanner(child:const WithdrawComplete(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.terms, page: () => _flavorBanner(child:Terms(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.webView, page: () => _flavorBanner(child:BasicWebView(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
    GetPage(name: Routes.accountActivation, page: () => _flavorBanner(child:AccountActivation(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
  ];

  static Widget _flavorBanner({
    required Widget child,
    bool show = true,
  }) =>
      show ? Banner(
              location: BannerLocation.topStart,
              message: F.appFlavor!.name,
              color: Colors.green.withOpacity(0.6),
              textStyle: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 12.0,
                letterSpacing: 1.0,
              ),
              child: child,
            ) : Container(
              child: child,
               );
}
