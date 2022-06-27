import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerificationCertCodeController extends GetxController {
  final TextEditingController certCodeController = TextEditingController();
  final RxString certCode = ''.obs;
  Timer _timer = Timer.periodic(const Duration(seconds: 1), (timer) {});
  final Rx<Duration> countdownTime = const Duration().obs;
  RxString get countdownString {
    String formatCounter(counterString) => counterString.toString().padLeft(2, '0');
    String minutes = formatCounter(countdownTime.value.inMinutes);
    String seconds = formatCounter(countdownTime.value.inSeconds.remainder(60));
    return '$minutes:$seconds'.obs;
  }

  @override
  void onReady() {
    startTimer();
    super.onReady();
  }

  @override
  void onClose() {
    _timer.cancel();
    super.onClose();
  }

  void updateCertCode(String code) {
    certCode.value = code;
  }

  void startTimer() {
    _timer.cancel();
    countdownTime.value = const Duration(minutes: 3);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      countdownTime.value = countdownTime.value - const Duration(seconds: 1);

      if (countdownTime.value.inSeconds == 0) {
        timer.cancel();
      }
    });
  }
}
