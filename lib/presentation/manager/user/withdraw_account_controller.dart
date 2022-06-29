import 'package:get/get.dart';

class WithdrawAccountController extends GetxController {
  final RxBool isWithdrawable = false.obs;
  final RxBool checkAll = false.obs;
  final RxBool check1 = false.obs;
  final RxBool check2 = false.obs;

  void checkAllSteps() {
    checkAll.value = !checkAll.value;
  }

  void checkStep() {
    check1.value = !check1.value;
  }
}
