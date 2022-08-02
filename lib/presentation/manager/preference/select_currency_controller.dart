import 'dart:developer';

import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class SelectCurrencyController extends BaseGetXController {
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();
  final Rx<Currency> selectedCurrency = Rx(Currency.krw);

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list;
  }

  @override
  void onInit() async {
    selectedCurrency.value = await _localSaveUseCase.loadDisplayCurrency();
    super.onInit();
  }

  void selectCurrency(Currency currency) {
    selectedCurrency.value = currency;
    _localSaveUseCase.saveDisplayCurrency(currency: currency);
    RxEventBus.getInstance().postEvent(currency);
  }
}
