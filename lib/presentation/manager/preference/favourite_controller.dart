import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class FavouriteController extends GetxController with WidgetsBindingObserver {
  final RxBool favourite = true.obs;
  final RxString nickname = ''.obs;
  final RxString walletAddress = ''.obs;
  final RxBool isKeypadEnabled = false.obs;

  @override
  void onInit() {
    WidgetsBinding.instance.addObserver(this);
    super.onInit();
  }

  @override
  void onClose() {
    WidgetsBinding.instance.addObserver(this);
    super.onClose();
  }

  @override
  void didChangeMetrics() {
    catchKeyboardEvent();
  }

  void catchKeyboardEvent() {
    if (Get.mediaQuery.viewInsets.bottom > 100) {
      isKeypadEnabled.value = true;
    } else {
      isKeypadEnabled.value = false;
    }
  }

  void toggleFavourite() {
    favourite.value = !favourite.value;
  }
}
