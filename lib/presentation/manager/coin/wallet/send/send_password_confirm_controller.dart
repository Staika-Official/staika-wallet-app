/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/21
/// Time: 6:06 오후
import 'package:get/get.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/verification_private_key_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';

class SendPasswordConfirmController extends GetxController {
  RxString password = RxString('');

  setTextPassWord(String text) {
    password.value = text;
  }

  void isConfirmPassword(Function(String msg) f) async {
    final VerificationPrivateKeyUseCase useCase = VerificationPrivateKeyUseCase();
    final LocalSaveUseCase local = LocalSaveUseCase();
    final String? secretKey = await local.loadSecretKey();
    final String? email = await local.loadEmail();

    String? resultSecretKey = useCase.decrypt(secretKey!, email!, password.value);

    if (resultSecretKey == null) {
      f(Lang.current.password_not_matched);
      return;
    }

    RxEventBus.getInstance().postEvent(SecretKeyEvent(resultSecretKey));
    Get.back();
    // Get.toNamed (Routes.coinPrice);
  }
}
