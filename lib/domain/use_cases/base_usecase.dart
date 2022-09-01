import 'dart:async';
import 'dart:collection';

import 'package:get/get.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/11
/// Time: 1:42 오후
abstract class BaseUseCase {
  final Rxn<NetworkDataHelper> _helper = Rxn();
  final Map<String, StreamSubscription> _streamSubscription = HashMap();

  setNetWorkDataHelper(NetworkDataHelper helper) {
    _helper.value = helper;
  }

  void addStreamSubscription(String registerKey, StreamSubscription subscription){
    if (_streamSubscription.containsKey(registerKey)) {
      _streamSubscription[registerKey]!.cancel();
    }
    _streamSubscription[registerKey] = subscription;
  }


  NetworkDataHelper getNetWorkHelper() {
    if (_helper.value == null) {
      throw Exception('NetworkDataHelper Not Setting');
    }
    return _helper.value!;
  }

  onClose() {
    _helper.close();
    for (var element in _streamSubscription.values) {
      element.cancel();
    }
    _streamSubscription.clear();
  }
}
