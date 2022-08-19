import 'dart:async';
import 'dart:collection';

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
  final Rx<ErrorMessageEvent> _errorEvent = Rx(ErrorMessageEvent(''));
  final WeakReference<Map<String, StreamSubscription>> _streamSubscriptionMap = WeakReference(HashMap());

  List<BaseUseCase> creationUseCase(List<BaseUseCase> list);

  getUseCase(BaseUseCase useCase) {
    return _useCases.elementAt(_useCases.indexOf(useCase));
  }

  StreamSubscription addStreamSubscription(String registerKey, StreamSubscription subscription){
    _streamSubscriptionMap.target?[registerKey]?.cancel();
    _streamSubscriptionMap.target?[registerKey] = subscription;
    return subscription;
  }

  sendErrorMessage(String message , {ErrorViewType type = ErrorViewType.confirm, String title = ''}){
    final ErrorMessageEvent event = ErrorMessageEvent(message ,type: type, title: title);
    _errorEvent.value = event;
  }
  Rx<ErrorMessageEvent> getErrorMessageEvent(){
    return _errorEvent;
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
    _streamSubscriptionMap.target?.forEach((key, value) {value.cancel();});

  }

}
