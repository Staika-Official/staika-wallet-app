import 'package:get/get.dart';

typedef InitCallback = void Function();

class CreationWalletPasswordController extends GetxController {
  final RxString password = ''.obs;
  final RxString confirmPassword = ''.obs;
  final InitCallback initCallback;

  CreationWalletPasswordController(this.initCallback);

  @override
  void onInit() {
    Future.delayed(const Duration(milliseconds: 1), initCallback);
  }

  updatePassword(password, type) {
    switch (type) {
      case 'PW':
        this.password.value = password;
        break;
      case 'PW_CONFIRM':
        confirmPassword.value = password;
        break;
    }
  }
}