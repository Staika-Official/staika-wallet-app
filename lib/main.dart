import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:kakao_flutter_sdk/kakao_flutter_sdk.dart';
import 'package:kakao_flutter_sdk_user/kakao_flutter_sdk_user.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/firebase/core.dart';
import 'package:staika_app/core/firebase/crashlytics.dart';
import 'package:staika_app/core/localizely.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/core/services.dart';
import 'package:staika_app/presentation/pages/coin/main/coin_main_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/detail/wallet_detail_view.dart';
import 'package:staika_app/presentation/components/basic_webview.dart';
import 'package:staika_app/presentation/pages/coin/wallet/recive/wallet_receive_view.dart';
import 'package:staika_app/presentation/pages/coin/wallet/send/send_main_view.dart';
import 'package:staika_app/presentation/pages/event/event_detail.dart';
import 'package:staika_app/presentation/pages/event/event_invitation.dart';
import 'package:staika_app/presentation/pages/preference/accordion_board.dart';
import 'package:staika_app/presentation/pages/preference/favourite.dart';
import 'package:staika_app/presentation/pages/preference/index.dart';
import 'package:staika_app/presentation/pages/preference/my_page.dart';
import 'package:staika_app/presentation/pages/preference/notification_alert.dart';
import 'package:staika_app/presentation/pages/preference/select_currency.dart';
import 'package:staika_app/presentation/pages/terms/index.dart';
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
import 'package:staika_app/presentation/pages/user/wallet_password.dart';
import 'package:staika_app/presentation/pages/user/withdrawal/withdraw_account.dart';
import 'package:staika_app/presentation/pages/user/withdrawal/withdraw_complete.dart';
import 'package:uuid/uuid.dart';

import 'flavors.dart';
import 'presentation/components/auth_middleware.dart';
import 'presentation/pages/coin/wallet/send/send_coin_completion_view.dart';
import 'presentation/pages/coin/wallet/send/send_password_confirm_view.dart';
import 'presentation/pages/coin/wallet/send/send_price_view.dart';
import 'presentation/pages/coin/wallet/send/send_qr_scan_view.dart';
import 'presentation/pages/user/join/account_activation.dart';
import 'presentation/pages/user/join/creation_wallet.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await initFirebase();

  //TODO. message 처리 필요
}

void main({isTest = false}) async {
  await runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized(); // async로 할 때 반드시 호출
    KakaoSdk.init(nativeAppKey: 'fa0fa3062cb5ef31a36c16fe46f0b80c');
    initLocalizely();
    await initFirebase();
    await initFirebasePackages(isTest: isTest);
    await Hive.initFlutter();
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
    String? uuid = await localSaveUseCase.loadUuid();

    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    if (uuid == null || uuid.isEmpty) {
      localSaveUseCase.saveUuid(uuid: const Uuid().v4());
    }

    runApp(MyApp());
    // runApp(
    //   DevicePreview(builder: (context) => const MyApp())
    // );
  }, (error, stack) {
    recordCrashlyticsError(error, stack);
  });
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  static FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  static FirebaseAnalyticsObserver observer = FirebaseAnalyticsObserver(analytics: analytics);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      builder: (context, child) {
        return MediaQuery(data: MediaQuery.of(context).copyWith(textScaleFactor: 1), child: child!);
      },
      title: 'Flutter Demo',
      theme: ThemeData(
        fontFamily: 'Pretendard',
      ).copyWith(
        primaryColor: Color(0xffe5e5e5),
      ),
      initialBinding: BindingsBuilder(() {
        Get.put(AuthService());
      }),
      localizationsDelegates: const [
        Lang.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: Lang.delegate.supportedLocales,
      navigatorObservers: <NavigatorObserver>[observer],
      initialRoute: Routes.init,
      getPages: [
        GetPage(name: Routes.init, middlewares: [AuthMiddleware()], page: () => _flavorBanner(child: Login(), show: F.appFlavor!.name == Flavor.DEV.name || F.appFlavor!.name == Flavor.STAGE.name)),
        GetPage(name: Routes.login, page: () => Login()),
        GetPage(name: Routes.joinCreationWallet, page: () => CreationWallet()),
        GetPage(name: Routes.joinOnboard, page: () => OnBoarding()),
        GetPage(name: Routes.joinTerms, page: () => JoinTerm()),
        GetPage(name: Routes.joinVerificationEmail, page: () => VerificationEmail()),
        GetPage(name: Routes.joinVerificationEmailConfirm, page: () => VerificationEmailConfirm()),
        GetPage(name: Routes.joinCreationWalletPassword, page: () => CreationWalletPassword()),
        GetPage(name: Routes.joinFinish, page: () => FinishJoin()),
        GetPage(name: Routes.coinList, page: () => const CoinMainView()),
        GetPage(name: Routes.coinDetail, page: () => WalletDetailView()),
        GetPage(name: Routes.coinSend, page: () => SendMainView()),
        GetPage(name: Routes.coinQRScan, page: () => SendQRScanView()),
        GetPage(name: Routes.coinPrice, page: () => SendPriceView()),
        GetPage(name: Routes.coinReceive, page: () => WalletReceive()),
        GetPage(name: Routes.coinPassword, page: () => SendPassWordConfirmView()),
        GetPage(name: Routes.coinCompletion, page: () => SendCoinCompletionView()),
        GetPage(name: Routes.verificationTerm, page: () => VerificationTerms()),
        GetPage(name: Routes.verificationName, page: () => VerificationName()),
        GetPage(name: Routes.verificationDetail, page: () => VerificationDetail()),
        GetPage(name: Routes.verificationMobile, page: () => VerificationMobile()),
        GetPage(name: Routes.verificationCertCode, page: () => VerificationCertCode()),
        GetPage(name: Routes.verificationComplete, page: () => VerificationComplete()),
        GetPage(name: Routes.eventDetail, page: () => EventDetail()),
        GetPage(name: Routes.eventInvitation, page: () => EventInvitation()),
        GetPage(name: Routes.preferences, page: () => Preferences()),
        GetPage(name: Routes.preferenceCurrency, page: () => SelectCurrency()),
        GetPage(name: Routes.preferenceFavourite, page: () => Favourite()),
        GetPage(name: Routes.preferenceBoard, page: () => AccordionBoard()),
        GetPage(name: Routes.preferenceNotificationAlert, page: () => NotificationAlert()),
        GetPage(name: Routes.myPage, page: () => MyPage()),
        GetPage(name: Routes.withdrawAccount, page: () => WithdrawAccount()),
        GetPage(name: Routes.withdrawComplete, page: () => WithdrawComplete()),
        GetPage(name: Routes.terms, page: () => Terms()),
        GetPage(name: Routes.walletPassword, page: () => WalletPassword()),
        GetPage(name: Routes.webView, page: () => BasicWebView()),
        GetPage(name: Routes.accountActivation, page: () => AccountActivation()),
      ],
    );
  }

  Widget _flavorBanner({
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
