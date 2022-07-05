import 'dart:async';

import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:get/get.dart';

class EditProfileController extends GetxController {
  final RxString nickname = ''.obs;
  final int maxNickNameLength = 20;
  final RxBool isEditMode = false.obs;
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

  void toggleEditMode() {
    isEditMode.value = !isEditMode.value;
  }

  void updateNickName(nickname) {
    this.nickname.value = nickname;
  }
}
