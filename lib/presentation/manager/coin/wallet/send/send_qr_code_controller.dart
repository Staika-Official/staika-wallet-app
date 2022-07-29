import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';

class SendQrCodeController extends GetxController with GetSingleTickerProviderStateMixin {
  final RxString address = RxString('');
  final GlobalKey qrInfoContainer = GlobalKey();
  final Rx<double?> qrInfoContainerHeight = 0.0.obs;
  late final AnimationController animationController;

  @override
  void onInit() {
    animationController = AnimationController(vsync: this, duration: Duration(milliseconds: 1200))..repeat(reverse: true);
    super.onInit();
  }

  @override
  void onReady() {
    qrInfoContainerHeight.value = qrInfoContainer.currentContext?.size?.height;
    super.onReady();
  }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }

  void postAddress(String? address) {
    QrEvent qrEvent = QrEvent(address!);
    RxEventBus.getInstance().postEvent(qrEvent);
    Get.back();
  }
}
