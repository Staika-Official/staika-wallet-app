import 'package:get/get.dart';

class TermsController extends GetxController {
  final RxString termTitle = ''.obs;
  final RxString termContent = ''.obs;

  @override
  void onInit() {
    super.onInit();
    termTitle.value = Get.arguments['title'];
    termContent.value = Get.arguments['content'];
  }
}
