import 'dart:async';

import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:get/get.dart';

class FavouriteController extends GetxController {
  final RxBool favourite = true.obs;
  final RxString nickname = ''.obs;
  final RxString walletAddress = ''.obs;
  final RxBool isKeyboardVisible = false.obs;
  late final StreamSubscription<bool> keyboardSubscription;

  @override
  void onInit() {
    KeyboardVisibilityController keyboardController = KeyboardVisibilityController();
    keyboardSubscription = keyboardController.onChange.listen((bool visible) {
      isKeyboardVisible.value = visible;
    });
    super.onInit();
  }

  @override
  void onClose() {
    keyboardSubscription.cancel();
    super.onClose();
  }

  void toggleFavourite() {
    favourite.value = !favourite.value;
  }
}
