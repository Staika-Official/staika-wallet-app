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
  final List<BaseUseCase> _useCases = [];
  final Rxn<StreamSubscription> _keyboardSubscription = Rxn();
  final Rxn<ScrollController> _listScrollController = Rxn();
  final Rx<ErrorMessageEvent> _errorEvent = Rx(ErrorMessageEvent(''));
  final WeakReference<Map<String, StreamSubscription>> _streamSubscriptionMap = WeakReference(HashMap());

  List<BaseUseCase> creationUseCase();

  void registerKeyboardSubscription(StreamSubscription subscription){
    _keyboardSubscription.value = subscription;
  }

  void registerListScrollController(ScrollController scrollController){
    _listScrollController.value = scrollController;
  }

  ScrollController? getScrollController(){
    return _listScrollController.value;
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
    _useCases.addAll(creationUseCase());
    for (var element in _useCases) {
      element.setNetWorkDataHelper(getNetworkDataHelper());
      element.setErrorMessage(sendErrorMessage);
      element.setStreamSubscription(_streamSubscriptionMap);
    }
  }

  @override
  void onClose() {
    super.onClose();
    _keyboardSubscription.value?.cancel();
    _listScrollController.value?.dispose();
    getNetworkDataHelper().cancelAll();
    _streamSubscriptionMap.target?.forEach((key, value) {value.cancel();});
    for (var element in _useCases) {element.helperAndErrorMessageFunctionClear();}
    _useCases.clear();

  }

}
