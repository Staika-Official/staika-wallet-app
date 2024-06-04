import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

Future<void> initCrashlytics() async {
  final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
  String? userId = await localSaveUseCase.loadUaaId();

  await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);

  if (userId != null) {
    await FirebaseCrashlytics.instance.setUserIdentifier(userId.toString());
  }
}

void recordCrashlyticsError(error, stack) {
  FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
}
