import 'dart:async';

import 'package:get/get.dart';
import 'package:staika_app/presentation/components/mixin/keyboard_visibility_mixin.dart';

class FavouriteController extends GetxController with KeyboardVisibilityMixin {
  final RxBool favourite = true.obs;
  final RxString nickname = ''.obs;
  final RxString walletAddress = ''.obs;
  final RxBool isKeyboardVisible = false.obs;
  late final StreamSubscription keyboardSubscription;

  @override
  void onInit() {
    keyboardSubscription = initKeyboardVisibilityListener(isKeyboardVisible);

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
