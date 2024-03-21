import 'dart:async';
import 'dart:io';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:localizely_sdk/localizely_sdk.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/firebase/core.dart';
import 'package:staika_app/core/firebase/crashlytics.dart';
import 'package:staika_app/core/firebase/remote_config.dart';
import 'package:staika_app/core/localizely.dart';
import 'package:staika_app/core/services.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:uuid/uuid.dart';

import 'flavors.dart';
import 'presentation/manager/global_controller.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await initFirebase();

  //TODO. message 처리 필요
}

void main() async {
  await runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized(); // async로 할 때 반드시 호출
    initLocalizely();
    await initFirebase();
    await initFirebasePackages();
    await Hive.initFlutter();
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
    String? uuid = await localSaveUseCase.loadUuid();
    String defaultLocale = ['ko', 'en'].any((lang) => lang == Platform.localeName.split('_')[0]) ? Platform.localeName.split('_')[0] : 'en';
    String languageCode = await localSaveUseCase.loadLocaleLanguageCode() ?? defaultLocale;

    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    if (uuid == 'deviceId' || uuid == null || uuid.isEmpty) {
      await localSaveUseCase.saveUuid(uuid: const Uuid().v4());
    }

    Get.put(AuthService());
    runApp(MyApp(languageCode: languageCode));
    // runApp(
    //   DevicePreview(builder: (context) => const MyApp())
    // );
  }, (error, stack) {
    recordCrashlyticsError(error, stack);
  });
}

class MyApp extends StatelessWidget {
  final String languageCode;
  const MyApp({Key? key, required this.languageCode}) : super(key: key);

  static FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  static FirebaseAnalyticsObserver observer = FirebaseAnalyticsObserver(analytics: analytics);

  @override
  Widget build(BuildContext context) {
    Get.put(GlobalController());

    return LocalizelyInContextEditing(
      enabled: false,
      child: GetMaterialApp(
        builder: (context, child) {
          return MediaQuery(data: MediaQuery.of(context).copyWith(textScaleFactor: 1), child: child!);
        },
        title: F.appFlavor!.projectName,
        theme: ThemeData(
          fontFamily: 'Pretendard',
        ).copyWith(
          primaryColor: const Color(0xffe5e5e5),
        ),
        debugShowCheckedModeBanner: false,
        // initialBinding: BindingsBuilder(() {
        //   Get.put(AuthService());
        // }),
        localizationsDelegates: const [
          Lang.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        locale: Locale.fromSubtags(languageCode: languageCode),
        fallbackLocale: const Locale('en'),
        supportedLocales: Lang.delegate.supportedLocales,
        navigatorObservers: <NavigatorObserver>[observer],
        initialRoute: Routes.init,
        getPages: [...Routes.getPageItems],
      ),
    );
  }
}
