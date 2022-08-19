import 'dart:async';

import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/11
/// Time: 1:42 오후
abstract class BaseUseCase {
  final Rxn<NetworkDataHelper> _helper = Rxn();
  final Rxn<Function(String message, {ErrorViewType type})> _errorMessage = Rxn();
  late Map<String, StreamSubscription> _streamSubscription;

  setNetWorkDataHelper(NetworkDataHelper helper) {
    _helper.value = helper;
  }

  setErrorMessage(Function(String message, {ErrorViewType type}) f) {
    _errorMessage.value = f;
  }

  setStreamSubscription(Map<String, StreamSubscription> streamSubscription){
    _streamSubscription = streamSubscription;
  }

  void addStreamSubscription(String registerKey, StreamSubscription subscription){
    if (_streamSubscription.containsKey(registerKey)) {
      _streamSubscription[registerKey]!.cancel();
    }
    _streamSubscription[registerKey] = subscription;
  }

  Map<String, StreamSubscription> getSubscription(){
    return _streamSubscription;
  }

  NetworkDataHelper getNetWorkHelper() {
    if (_helper.value == null) {
      throw Exception('NetworkDataHelper Not Setting');
    }
    return _helper.value!;
  }

  sendErrorMessage(String message, {ErrorViewType type = ErrorViewType.confirm}) {
    if (_errorMessage.value == null) {
      throw Exception('errorMessageFunction Not Setting');
    }
    _errorMessage.value!(message, type: type);
  }

  helperAndErrorMessageFunctionClear() {
    _helper.close();
    _errorMessage.close();
  }
}
