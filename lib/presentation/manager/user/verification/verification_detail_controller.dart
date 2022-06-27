import 'package:get/get.dart';

class VerificationDetailController extends GetxController {
  final RxString userBirthday = ''.obs;
  final RxString userGender = ''.obs;

  void updateBirthday(String dob) {
    userBirthday.value = dob;
  }

  void updateGender(String gender) {
    userGender.value = gender;
  }
}
