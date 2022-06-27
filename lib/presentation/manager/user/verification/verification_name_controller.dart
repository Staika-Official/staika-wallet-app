import 'package:get/get.dart';

class VerificationNameController extends GetxController {
  final RxString userName = ''.obs;

  void updateName(String name) {
    userName.value = name;
  }
}
