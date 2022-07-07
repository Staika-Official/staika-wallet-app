import 'package:get/get.dart';

class TermsController extends GetxController {
  final RxString termContent = ''.obs;

  @override
  void onInit() {
    super.onInit();
    termContent.value = Get.arguments['content'];

  }
}
