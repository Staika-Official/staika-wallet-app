import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/flavors.dart';
import 'package:staika_app/presentation/components/auth_middleware.dart';
import 'package:staika_app/presentation/components/basic_webview.dart';
import 'package:staika_app/presentation/components/maintenance_middleware.dart';
import 'package:staika_app/presentation/components/update_middleware.dart';
import 'package:staika_app/presentation/pages/coin/main/coin_main_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/detail/wallet_detail_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/nft/nft_item_detail_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/nft/nft_list_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/nft/nft_transaction_list_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/receive/wallet_receive_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_coin_completion_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_main_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_nft_completion_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_password_confirm_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_price_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_qr_scan_view.dart';
import 'package:staika_app/presentation/pages/create_wallet_webview.dart';
import 'package:staika_app/presentation/pages/event/event_detail.dart';
import 'package:staika_app/presentation/pages/event/event_invitation.dart';
import 'package:staika_app/presentation/pages/preference/accordion_board.dart';
import 'package:staika_app/presentation/pages/preference/favorite.dart';
import 'package:staika_app/presentation/pages/preference/index.dart';
import 'package:staika_app/presentation/pages/preference/key_backup.dart';
import 'package:staika_app/presentation/pages/preference/lab.dart';
import 'package:staika_app/presentation/pages/preference/lab_decode_secret_key.dart';
import 'package:staika_app/presentation/pages/preference/my_page.dart';
import 'package:staika_app/presentation/pages/preference/my_page_edit.dart';
import 'package:staika_app/presentation/pages/preference/notification_alert.dart';
import 'package:staika_app/presentation/pages/preference/select_currency.dart';
import 'package:staika_app/presentation/pages/preference/select_language.dart';
import 'package:staika_app/presentation/pages/terms/index.dart';
import 'package:staika_app/presentation/pages/user/app_maintenance.dart';
import 'package:staika_app/presentation/pages/user/app_update.dart';
import 'package:staika_app/presentation/pages/user/join/account_activation.dart';
import 'package:staika_app/presentation/pages/user/join/creation_wallet.dart';
import 'package:staika_app/presentation/pages/user/join/creation_wallet_password.dart';
import 'package:staika_app/presentation/pages/user/join/finish_join.dart';
import 'package:staika_app/presentation/pages/user/join/onboarding.dart';
import 'package:staika_app/presentation/pages/user/join/term.dart';
import 'package:staika_app/presentation/pages/user/join/verification_email.dart';
import 'package:staika_app/presentation/pages/user/join/verification_email_confirm.dart';
import 'package:staika_app/presentation/pages/user/login.dart';
import 'package:staika_app/presentation/pages/user/verification/verification_secret_key.dart';
import 'package:staika_app/presentation/pages/user/withdrawal/withdraw_account.dart';
import 'package:staika_app/presentation/pages/user/withdrawal/withdraw_complete.dart';

class Routes {
  static const String coinList = '/coin-list';
  static const String coinDetail = '/coin';
  static const String nftList = '/nft/list';
  static const String nftItemDetail = '/nft/detail';
  static const String nftTransactionsList = '/nft/transactions/list';
  static const String coinSend = '/coin/send';
  static const String coinQRScan = '/coin/send/qrScan';
  static const String coinPrice = '/coin/send/price';
  static const String coinPassword = '/coin/send/price/password';
  static const String coinCompletion = '/coin/send/price/password/coinCompletionView';
  static const String nftCompletion = '/coin/send/price/password/nftCompletionView';
  static const String coinReceive = '/coin/receive';
  static const String coinTransactions = '/coin/transactions';
  static const String verificationSecretKey = '/verification/secret-key';
  static const String event = '/event';
  static const String eventDetail = '/event-detail';
  static const String eventInvitation = '/event-invitation';
  static const String preferences = '/preferences';
  static const String preferenceLanguage = '/preferences/language';
  static const String preferenceCurrency = '/preferences/currency';
  static const String preferenceFavourite = '/preferences/favourite';
  static const String preferenceSeedBackup = '/preferences/seed_backup';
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
  static const String webWallet = '/web_wallet';
  static const String joinOnboard = '/join/onboard';
  static const String joinTerms = '/join/terms';
  static const String joinVerificationEmail = '/join/verification_email';
  static const String joinVerificationEmailConfirm = '/join/verification_email_confirm';
  static const String joinCreationWalletPassword = '/join/creation_wallet_password';
  static const String joinCreationWallet = '/join/creation_wallet';
  static const String joinFinish = '/join/finish_join';
  static const String webView = '/webview';
  static const String accountActivation = '/login/account_activation';
  static const String updateApp = '/app_update';
  static const String underMaintenance = '/app_maintenance';
  static const String lab = '/lab';
  static const String decodeSecretKey = '/lab/decode_secret_key';

  static List<GetPage> getPageItems = [
    GetPage(name: Routes.init, middlewares: [UpdateMiddleware(), MaintenanceMiddleware(), AuthMiddleware()], page: () => _flavorBanner(child: Login(), show: getShowPage())),
    GetPage(name: Routes.webWallet, page: () => _flavorBanner(child: CreateWalletWebview(), show: getShowPage())),
    GetPage(name: Routes.joinCreationWallet, page: () => _flavorBanner(child: CreationWallet(), show: getShowPage())),
    GetPage(name: Routes.joinOnboard, page: () => _flavorBanner(child: OnBoarding(), show: getShowPage())),
    GetPage(name: Routes.joinTerms, page: () => _flavorBanner(child: JoinTerm(), show: getShowPage())),
    GetPage(name: Routes.joinVerificationEmail, page: () => _flavorBanner(child: VerificationEmail(), show: getShowPage())),
    GetPage(name: Routes.joinVerificationEmailConfirm, page: () => _flavorBanner(child: VerificationEmailConfirm(), show: getShowPage())),
    GetPage(name: Routes.joinCreationWalletPassword, page: () => _flavorBanner(child: CreationWalletPassword(), show: getShowPage())),
    GetPage(name: Routes.joinFinish, page: () => _flavorBanner(child: FinishJoin(), show: getShowPage())),
    GetPage(name: Routes.coinList, page: () => _flavorBanner(child: const CoinMainView(), show: getShowPage())),
    GetPage(name: Routes.nftList, page: () => _flavorBanner(child: NftListView(), show: getShowPage())),
    GetPage(name: Routes.nftItemDetail, page: () => _flavorBanner(child: NftItemDetailView(), show: getShowPage())),
    GetPage(name: Routes.nftTransactionsList, page: () => _flavorBanner(child: NftTransactionListView(), show: getShowPage())),
    GetPage(name: Routes.coinDetail, page: () => _flavorBanner(child: WalletDetailView(), show: getShowPage())),
    GetPage(name: Routes.coinSend, page: () => _flavorBanner(child: SendMainView(), show: getShowPage())),
    GetPage(name: Routes.coinQRScan, page: () => _flavorBanner(child: SendQRScanView(), show: getShowPage())),
    GetPage(name: Routes.coinPrice, page: () => _flavorBanner(child: SendPriceView(), show: getShowPage())),
    GetPage(name: Routes.coinReceive, page: () => _flavorBanner(child: WalletReceive(), show: getShowPage())),
    GetPage(name: Routes.coinPassword, page: () => _flavorBanner(child: SendPassWordConfirmView(), show: getShowPage())),
    GetPage(name: Routes.coinCompletion, page: () => _flavorBanner(child: SendCoinCompletionView(), show: getShowPage())),
    GetPage(name: Routes.nftCompletion, page: () => _flavorBanner(child: SendNftCompletionView(), show: getShowPage())),
    GetPage(name: Routes.verificationSecretKey, page: () => _flavorBanner(child: VerificationSecretKey(), show: getShowPage())),
    GetPage(name: Routes.eventDetail, page: () => _flavorBanner(child: const EventDetail(), show: getShowPage())),
    GetPage(name: Routes.eventInvitation, page: () => _flavorBanner(child: const EventInvitation(), show: getShowPage())),
    GetPage(name: Routes.preferences, page: () => _flavorBanner(child: Preferences(), show: getShowPage())),
    GetPage(name: Routes.preferenceLanguage, page: () => _flavorBanner(child: SelectLanguage(), show: getShowPage())),
    GetPage(name: Routes.preferenceCurrency, page: () => _flavorBanner(child: SelectCurrency(), show: getShowPage())),
    GetPage(name: Routes.preferenceFavourite, page: () => _flavorBanner(child: Favourite(), show: getShowPage())),
    GetPage(name: Routes.preferenceSeedBackup, page: () => _flavorBanner(child: KeyBackup(), show: getShowPage())),
    GetPage(name: Routes.preferenceBoard, page: () => _flavorBanner(child: AccordionBoard(), show: getShowPage())),
    GetPage(name: Routes.preferenceNotificationAlert, page: () => _flavorBanner(child: NotificationAlert(), show: getShowPage())),
    GetPage(name: Routes.myPage, page: () => _flavorBanner(child: MyPage(), show: getShowPage())),
    GetPage(name: Routes.myPageEdit, page: () => _flavorBanner(child: MyPageEdit(), show: getShowPage())),
    GetPage(name: Routes.withdrawAccount, page: () => _flavorBanner(child: WithdrawAccount(), show: getShowPage())),
    GetPage(name: Routes.withdrawComplete, page: () => _flavorBanner(child: const WithdrawComplete(), show: getShowPage())),
    GetPage(name: Routes.terms, page: () => _flavorBanner(child: Terms(), show: getShowPage())),
    GetPage(name: Routes.webView, page: () => _flavorBanner(child: BasicWebView(), show: getShowPage())),
    GetPage(name: Routes.accountActivation, page: () => _flavorBanner(child: AccountActivation(), show: getShowPage())),
    GetPage(name: Routes.updateApp, page: () => _flavorBanner(child: const AppUpdate(), show: getShowPage())),
    GetPage(name: Routes.underMaintenance, page: () => _flavorBanner(child: const AppMaintenance(), show: getShowPage())),
    GetPage(name: Routes.lab, page: () => _flavorBanner(child: const Lab(), show: getShowPage())),
    GetPage(name: Routes.decodeSecretKey, page: () => _flavorBanner(child: LabDecodeSecretKey(), show: getShowPage())),
  ];

  static bool getShowPage() {
    return F.appFlavor!.name == Flavor.dev.name || F.appFlavor!.name == Flavor.stage.name;
  }

  static Widget _flavorBanner({
    required Widget child,
    bool show = true,
  }) =>
      show
          ? Banner(
              location: BannerLocation.topStart,
              message: F.appFlavor!.name,
              color: Colors.green.withOpacity(0.6),
              textStyle: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 12.0,
                letterSpacing: 1.0,
              ),
              child: child,
            )
          : Container(
              child: child,
            );
}
