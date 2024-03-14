import 'dart:async';
import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/24
/// Time: 10:50 오전
abstract class BaseGetXController extends GetxController with NetworkState {
  final List<BaseUseCase> _useCases = [];
  final Rxn<StreamSubscription> _keyboardSubscription = Rxn();
  final Rxn<ScrollController> _listScrollController = Rxn();
  final Rx<ErrorMessageEvent> _errorEvent = Rx(ErrorMessageEvent(''));
  final Map<String, StreamSubscription> _streamSubscriptionMap = HashMap();
  final Queue<NotifyManager> _rxItems = Queue();
  final RxBool _isConnectedToNetwork = RxBool(true);
  late final StreamSubscription<InternetConnectionStatus> _connectionListener;

  List<BaseUseCase> creationUseCase();

  bool get isConnectedToNetwork => _isConnectedToNetwork.value;

  void registerKeyboardSubscription(StreamSubscription subscription) {
    _keyboardSubscription.value = subscription;
  }

  void registerListScrollController(ScrollController scrollController) {
    _listScrollController.value = scrollController;
  }

  void addRxItems(List<NotifyManager> item) {
    item.map((e) => _rxItems.add(e));
  }

  ScrollController? getScrollController() {
    return _listScrollController.value;
  }

  void addStreamSubscription(String registerKey, StreamSubscription subscription) {
    if (_streamSubscriptionMap.containsKey(registerKey)) {
      _streamSubscriptionMap[registerKey]!.cancel();
    }
    _streamSubscriptionMap[registerKey] = subscription;
  }

  void streamInternetConnection() {
    _connectionListener = InternetConnectionChecker().onStatusChange.listen((status) {
      switch (status) {
        case InternetConnectionStatus.connected:
          _isConnectedToNetwork.value = true;
          break;
        case InternetConnectionStatus.disconnected:
          _isConnectedToNetwork.value = false;
          break;
      }
    });
  }

  sendErrorMessage(String message, {Function()? onConfirm, ErrorViewType type = ErrorViewType.confirm, String title = ''}) {
    final ErrorMessageEvent event = ErrorMessageEvent(message, onConfirm: onConfirm, type: type, title: title);
    _errorEvent.value = event;
  }

  Rx<ErrorMessageEvent> getErrorMessageEvent() {
    return _errorEvent;
  }

  @override
  void onInit() {
    super.onInit();
    _useCases.addAll(creationUseCase());
    for (var element in _useCases) {
      element.setNetWorkDataHelper(getNetworkDataHelper());
    }
    addRxItems([
      _errorEvent,
    ]);
    streamInternetConnection();
  }

  @override
  void onClose() {
    super.onClose();
    _keyboardSubscription.value?.cancel();
    _connectionListener.cancel();
    _listScrollController.value?.dispose();
    getNetworkDataHelper().cancelAll();
    _streamSubscriptionMap.forEach((key, value) {
      value.cancel();
    });
    for (var element in _useCases) {
      element.onClose();
    }
    for (var element in _rxItems) {
      if (!element.subject.isClosed) {
        element.close();
      }
    }
    _rxItems.clear();
    _useCases.clear();
  }
}
