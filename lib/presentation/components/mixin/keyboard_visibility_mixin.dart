import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:get/get.dart';

mixin KeyboardVisibilityMixin {
  StreamSubscription initKeyboardVisibilityListener(RxBool isKeyboardVisible) {
    KeyboardVisibilityController keyboardController = KeyboardVisibilityController();
    return keyboardController.onChange.listen((bool visible) {
      isKeyboardVisible.value = visible;
    });
  }
}
