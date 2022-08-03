import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/24
/// Time: 10:50 오전
abstract class BaseGetXController extends GetxController with NetworkState  {
  List<BaseUseCase> _useCases = [];
  StreamSubscription? keyboardSubscription;
  ScrollController? listScrollController;
  Rx<ErrorMessageEvent> errorEvent = Rx(ErrorMessageEvent(''));

  List<BaseUseCase> creationUseCase(List<BaseUseCase> list);

  getUseCase(BaseUseCase useCase) {
    return _useCases.elementAt(_useCases.indexOf(useCase));
  }

  sendErrorMessage(String message , {ErrorViewType type = ErrorViewType.confirm, String title = ''}){
    final ErrorMessageEvent event = ErrorMessageEvent(message ,type: type, title: title);
    errorEvent.value = event;
  }

  @override
  void onInit() {
    super.onInit();
    _useCases = creationUseCase(_useCases);
    for (var element in _useCases) {
      element.setNetWorkDataHelper(getNetworkDataHelper());
      element.setErrorMessage(sendErrorMessage);
    }
  }

  @override
  void onClose() {
    super.onClose();
    keyboardSubscription?.cancel();
    listScrollController?.dispose();
    getNetworkDataHelper().cancelAll();

  }

}
