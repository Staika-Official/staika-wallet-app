import 'package:firebase_core/firebase_core.dart';
import 'package:staika_app/core/firebase/cloud_messaging.dart';
import 'package:staika_app/core/firebase/crashlytics.dart';
import 'package:staika_app/core/firebase/dynamic_link.dart';
import 'package:staika_app/core/firebase/firebase_options.dart';
import 'package:staika_app/core/firebase/remote_config.dart';

Future<void> initFirebase() async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
}

Future<void> initFirebasePackages() async {
  await initDynamicLink();
  await initCrashlytics();
  await initRemoteConfig();
  await initFcm();
}
