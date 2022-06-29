import 'dart:async';

import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';

class VerificationDetailController extends GetxController {
  final RxString userBirthday = ''.obs;
  RxBool get isBirthdayValid {
    return (userBirthday.value.isNotEmpty && userBirthday.value.length == 8).obs;
  }

  final RxString userGender = ''.obs;
  RxBool get isGenderValid {
    return userGender.value.isNotEmpty.obs;
  }

  RxBool get isFormValid {
    return (isBirthdayValid.value && isGenderValid.value).obs;
  }

  late Worker _rxWorker;

  @override
  void onInit() {
    _rxWorker = streamEvent();

    super.onInit();
  }

  @override
  void onClose() {
    _rxWorker.dispose();

    super.onClose();
  }

  Worker streamEvent() {
    return everAll([userBirthday, userGender], (_) {
      if (isFormValid.value) {
        Timer(Duration(milliseconds: 300), () => Get.toNamed(Routes.verificationMobile));
      }
    });
  }

  void updateBirthday(String dob) {
    userBirthday.value = dob;
  }

  void updateGender(String gender) {
    userGender.value = gender;
  }
}
