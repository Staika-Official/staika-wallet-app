import 'dart:async';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/login_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class LoginController extends BaseGetXController {
  final LoginUseCase useCase = LoginUseCase();
  final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();

  @override
  List<BaseUseCase> creationUseCase() {
    return [useCase];
  }

  Future<bool> login(SocialType socialType, {bool forceLogin = false}) async {
    final Completer<bool> completer = Completer();
    useCase.login(socialType, localSaveUseCase, forceLogin).then((loginStatus) {
      switch (loginStatus) {
        case LoginStatus.created:
          localSaveUseCase.saveSocialType(type: socialType);
          localSaveUseCase.saveSignInStep(step: SignInStep.board);
          Get.offAllNamed(Routes.joinOnboard);
          break;
        case LoginStatus.successButFakeEmail:
          localSaveUseCase.saveSocialType(type: socialType);
          localSaveUseCase.saveSignInStep(step: SignInStep.email);
          Get.toNamed(Routes.joinVerificationEmail);
          break;
        case LoginStatus.terminationRequested:
          Get.toNamed(Routes.accountActivation);
          break;
        case LoginStatus.terminationCompleted:
          sendErrorMessage('탈퇴한 회원의 이메일 주소로는 신규 가입이 불가합니다. 다른 이메일 주소를 사용해 주세요.', title: '확인해주세요');
          break;
        case LoginStatus.failed:
          sendErrorMessage('로그인에 실패하였습니다.');
          break;
        case LoginStatus.success:
          localSaveUseCase.saveSocialType(type: socialType);
          localSaveUseCase.saveSignInStep(step: SignInStep.complete);
          if (!forceLogin) {
            Get.offAllNamed(Routes.coinList);
          }
          completer.complete(forceLogin);
          return;
        case LoginStatus.alreadyConnectedDevice:
          // sendErrorMessage('다른 기기에 로그인되어 있습니다. 해당 기기의 로그인을 해제 후 로그인 하시겠습니까?', type: ErrorViewType.customNormal, title: '확인해주세요');
          // break;
          completer.complete(true);
          return;
        case LoginStatus.successButNotWallet:
          localSaveUseCase.saveSocialType(type: socialType);
          localSaveUseCase.saveSignInStep(step: SignInStep.password);
          Get.offAllNamed(Routes.joinCreationWalletPassword);
          break;
      }
      completer.complete(false);
    }, onError: (error) {
        print(error);
      }
    );

    return completer.future;
  }
}
