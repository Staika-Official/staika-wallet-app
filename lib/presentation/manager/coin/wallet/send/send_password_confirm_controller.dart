/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/21
/// Time: 6:06 오후
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/verification_private_key_usecase.dart';

class SendPasswordConfirmController extends GetxController {
  RxString password = RxString('');

  setTextPassWord(String text){
    password.value = text;
  }
  void isConfirmPassword(Function(String msg) f) async{
    final VerificationPrivateKeyUseCase useCase = VerificationPrivateKeyUseCase();
    final LocalSaveUseCase local = LocalSaveUseCase();
    final String? secretKey = await local.loadSecretKey();
    final String? email = await local.loadEmail();

    try {
      String resultSecretKey = useCase.decrypt(secretKey!, email!, password.value);
      RxEventBus.getInstance().postOneEvent(resultSecretKey);
      Get.toNamed (Routes.coinPrice);
    } catch (e) {
      f('비밀번호가 일치하지 않습니다.');
      print('error${e.toString()}');
    }

  }
}
