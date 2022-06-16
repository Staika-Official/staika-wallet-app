import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum UserInfoType { name, birthday, mobileNumber }

class VerificationController extends GetxController {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController birthdayController = TextEditingController();
  final TextEditingController mobileNumberController = TextEditingController();
  final RxString userName = ''.obs;
  final RxString userBirthday = ''.obs;
  final RxString userMobileNumber = ''.obs;
  final RxString telecom = ''.obs;
  final RxString userGender = ''.obs;

  final List<String> telecomList = ['SKT', 'KT', 'LGU'];

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onClose() {
    nameController.dispose();
    birthdayController.dispose();
    mobileNumberController.dispose();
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
    }
  }

  void updateGender(String gender) {
    userGender.value = gender;
  }

  void updateTelecom(String telecom) {
    this.telecom.value = telecom;
    Get.back();
  }
}
