/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/21
/// Time: 6:06 오후
import 'package:get/get.dart';

class SendPasswordConfirmController extends GetxController {
  RxString password = RxString('');

  setTextPassWord(String text){
    password.value = text;
  }
}
