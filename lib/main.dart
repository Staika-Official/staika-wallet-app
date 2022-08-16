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
import 'package:uuid/uuid.dart';
import 'flavors.dart';


Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await initFirebase();

  //TODO. message 처리 필요
}

void main({isTest = false}) async {
  await runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized(); // async로 할 때 반드시 호출
    KakaoSdk.init(nativeAppKey: F.appFlavor!.nativeAppKey);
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
      title: F.appFlavor!.projectName,
      theme: ThemeData(
        fontFamily: 'Pretendard',
      ).copyWith(
        primaryColor: const Color(0xffe5e5e5),
      ),
      debugShowCheckedModeBanner: false,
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
        ...Routes.getPageItems
      ],
    );
  }


}
