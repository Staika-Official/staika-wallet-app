import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/login_usecase.dart';
import 'package:staika_app/presentation/components/error_view_mixin.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class LoginController extends BaseGetXController {
  final LoginUseCase useCase = LoginUseCase();
  final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(useCase);
  }

  void login(SocialType socialType) async {

    final LoginStatus loginStatus = await useCase.login(socialType, localSaveUseCase);
    switch (loginStatus) {
      case LoginStatus.created:
        localSaveUseCase.saveSocialType(type: socialType);
        localSaveUseCase.saveSignInStep(step: SignInStep.board);
        Get.toNamed(Routes.joinOnboard);
        break;
      case LoginStatus.successButFakeEmail:
        localSaveUseCase.saveSocialType(type: socialType);
        localSaveUseCase.saveSignInStep(step: SignInStep.email);
        Get.toNamed(Routes.joinVerificationEmail);
        break;
      case LoginStatus.success:
        localSaveUseCase.saveSocialType(type: socialType);
        localSaveUseCase.saveSignInStep(step: SignInStep.complete);
        Get.toNamed(Routes.coinList);
        break;
      case LoginStatus.terminationRequested:
        Get.toNamed(Routes.accountActivation);
        break;
      case LoginStatus.terminationCompleted:
        sendErrorMessage('탈퇴한 회원의 이매일 주소로는 신규 가입이 불가합니다. 다른 이메일 주소를 사용해 주세요.', title: '확인해주세요');
        break;
      case LoginStatus.failed:
        break;
    }
  }
}