import 'package:get/get.dart';

class TermsController extends GetxController {
  final RxString termCode = ''.obs;
  RxString get termName {
    switch (termCode.value) {
      case '01':
        return '이용약관'.obs;
      case '02':
        return '개인정보 처리방침'.obs;
      case '03':
        return '마케팅 동의'.obs;
      case '04':
        return '서비스 이용약관'.obs;
      default:
        return '이용약관'.obs;
    }
  }

  RxString get termContent {
    switch (termCode.value) {
      case '01':
        return '이용약관 내용'.obs;
      case '02':
        return '개인정보 처리방침 내용'.obs;
      case '03':
        return '마케팅 동의 내용'.obs;
      case '04':
        return '서비스 이용약관 내용'.obs;
      default:
        return '이용약관 내용'.obs;
    }
  }

  @override
  void onInit() {
    termCode.value = Get.arguments['termCode'];
    super.onInit();
  }
}
