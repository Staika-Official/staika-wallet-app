import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/user_info_type.dart';

class VerificationController extends GetxController {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController birthdayController = TextEditingController();
  final TextEditingController mobileNumberController = TextEditingController();
  final TextEditingController certCodeController = TextEditingController();
  final RxString userName = ''.obs;
  final RxString userBirthday = ''.obs;
  final RxString userMobileNumber = ''.obs;
  final RxString telecom = ''.obs;
  final RxString userGender = ''.obs;
  final RxString certCode = ''.obs;
  Timer _timer = Timer.periodic(const Duration(seconds: 1), (timer) {});
  final Rx<Duration> _countdownTime = const Duration().obs;
  RxString get countdownString {
    String formatCounter(counterString) => counterString.toString().padLeft(2, '0');
    String minutes = formatCounter(_countdownTime.value.inMinutes);
    String seconds = formatCounter(_countdownTime.value.inSeconds.remainder(60));
    return '$minutes:$seconds'.obs;
  }

  final List<String> telecomList = [
    'SKT',
    'KT',
    'LG U+',
    'SKT 알뜰폰',
    'KT 알뜰폰',
    'LG U+ 알뜰폰',
  ];

  @override
  void onClose() {
    nameController.dispose();
    birthdayController.dispose();
    mobileNumberController.dispose();
    certCodeController.dispose();
    super.onClose();
  }

  void updateDetailString(String text, UserInfoType type) {
    switch (type) {
      case UserInfoType.name:
        userName.value = text;
        break;
      case UserInfoType.birthday:
        userBirthday.value = text;
        break;
      case UserInfoType.mobileNumber:
        userMobileNumber.value = text;
        break;
      case UserInfoType.certCode:
        certCode.value = text;
        break;
    }
  }

  void updateGender(String gender) {
    userGender.value = gender;
  }

  void updateTelecom(String telecom) {
    this.telecom.value = telecom;
    Get.back();
  }

  void startTimer() {
    _timer.cancel();
    _countdownTime.value = const Duration(minutes: 3);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _countdownTime.value = _countdownTime.value - const Duration(seconds: 1);

      if (_countdownTime.value.inSeconds == 0) {
        timer.cancel();
      }
    });
  }
}
