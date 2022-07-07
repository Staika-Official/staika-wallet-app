import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/login_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class LoginController extends BaseGetXController {
  final LoginUseCase useCase = LoginUseCase();
  final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();

  LoginController() {
    useCase.setNetworkDataHelper(getNetworkDataHelper());
  }

  void login(SocialType socialType) async {
    final bool login = await useCase.login(socialType, localSaveUseCase);
    if (login) {
      localSaveUseCase.saveSocialType( type: socialType);
      localSaveUseCase.saveSignInStep(step: SignInStep.board);
      Get.toNamed(Routes.joinOnboard);
    }
  }
}
