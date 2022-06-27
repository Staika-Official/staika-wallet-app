import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerificationMobileController extends GetxController {
  final RxString userMobileNumber = ''.obs;
  final RxString telecom = ''.obs;

  final List<String> telecomList = [
    'SKT',
    'KT',
    'LG U+',
    'SKT 알뜰폰',
    'KT 알뜰폰',
    'LG U+ 알뜰폰',
  ];

  void updateMobileNumber(String mobileNumber) {
    userMobileNumber.value = mobileNumber;
  }

  void updateTelecom(String telecom) {
    this.telecom.value = telecom;
    Get.back();
  }
}
