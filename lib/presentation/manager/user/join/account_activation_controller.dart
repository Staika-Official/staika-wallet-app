import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/services.dart';
import 'package:staika_app/domain/use_cases/account_activation_usecase.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/login_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class AccountActivationController extends BaseGetXController {
  final AccountActivationUseCase accountActivationUseCase = AccountActivationUseCase();
  final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();

  @override
  List<BaseUseCase> creationUseCase() {
    return [accountActivationUseCase];
  }

  activationAccount() async {
    bool activated = await accountActivationUseCase.activationAccount();
    if (activated) {
      await localSaveUseCase.saveSignInStep(step: SignInStep.complete);
      Get.offAndToNamed(Routes.coinList);
    } else {
      goLogin();
    }
  }

  goLogin() {
    final LoginAndOutUseCase useCase = LoginAndOutUseCase();
    useCase.logout().then((value) {
      if (value) {
        AuthService.to.signInStep.value = SignInStep.init;
        Get.offAllNamed(Routes.init);
      }
    });
  }
}
