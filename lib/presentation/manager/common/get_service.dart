import 'dart:collection';

import 'package:get/get.dart';
import 'package:staika_app/core/event/on_event/select_wallet_model_impl.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/27
/// Time: 5:50 오후
class EventService extends GetxService {
  static EventService get to => Get.find();

  final SelectWalletModelEvent eventModel = SelectWalletModelEvent();
}

class ControllerService extends GetxService {
  static ControllerService get to => Get.find();
  GetxController? _currentCallController;
  final Map<String, GetxController> _controllerStack = HashMap();

  void addController(String key, GetxController controller) {
    _controllerStack[key] = controller;
  }

  GetxController? getController(String key) {
    return _controllerStack[key];
  }

  void previousRouteCall(String key) {
    if (_controllerStack.containsKey(key)) {
      final GetxController getXController = _controllerStack[key]!;
      if (_currentCallController != null) {
        if (_currentCallController == getXController) {
          return;
        }
      }

      _currentCallController = _controllerStack[key]!;
      _currentCallController!.onReady();
    }
  }
}
