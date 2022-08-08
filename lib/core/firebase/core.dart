import 'package:firebase_core/firebase_core.dart';
import 'package:staika_app/core/firebase/cloud_messaging.dart';
import 'package:staika_app/core/firebase/crashlytics.dart';
import 'package:staika_app/core/firebase/dynamic_link.dart';
import 'package:staika_app/core/firebase/firebase_options.dart';
import 'package:staika_app/core/firebase/remote_config.dart';
import 'package:staika_app/flavors.dart';

Future<void> initFirebase() async {
  await Firebase.initializeApp(
    name: F.appFlavor!.projectName,
    options: BaseFirebaseOptions.currentPlatform,
  );
}

Future<void> initFirebasePackages({isTest = false}) async {
  await initDynamicLink();
  await initCrashlytics();
  await initRemoteConfig();
  if (!isTest) {
    await initFcm();
  }
}
