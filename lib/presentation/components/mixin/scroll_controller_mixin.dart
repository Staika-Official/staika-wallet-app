import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/29
/// Time: 1:53 오후
mixin ScrollControllerMixin {
  double _offset = 0.8;
  bool _isTriggered = false;

  setListScrollController<T>(ScrollController? controller, Function() func, {RxBool? animated, int animatedOffSet = 0}) {
    if (controller == null) {
      return;
    }
    controller.addListener(() async {
      double trigger = _offset * controller.position.maxScrollExtent;
      if (animated != null) {
        animated.value = controller.offset >= 30;
      }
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
