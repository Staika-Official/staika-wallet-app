import 'dart:ui';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class SelectLanguageController extends BaseGetXController {
  final Rx<Locale> selectedLanguage = Rx(Locale(Intl.getCurrentLocale().split('_')[0]));

  @override
  List<BaseUseCase> creationUseCase() {
    return List.empty();
  }

  void selectLanguage(Locale locale) async {
    selectedLanguage.value = locale;
    await Lang.load(locale);
    LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
    localSaveUseCase.saveLocaleLanguageCode(value: locale.languageCode);
    Get.updateLocale(locale);
    print(Get.deviceLocale);
  }
}
