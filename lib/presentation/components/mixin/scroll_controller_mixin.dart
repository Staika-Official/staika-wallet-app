import 'package:flutter/material.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/29
/// Time: 1:53 오후
mixin ScrollControllerMixIn {
  double _offset = 0.8;
  bool _isTriggered = false;

  setListScrollController<T>(ScrollController controller,Function() func) {
    controller.addListener(() async {
      double trigger = _offset * controller.position.maxScrollExtent;
      if (controller.position.pixels > trigger) {
        if (!_isTriggered) {
          _isTriggered = true;
        } else {
          _offset = 10;
          await func();
          _offset = 0.8;
          _isTriggered = false;
        }
      }
    });
  }
}