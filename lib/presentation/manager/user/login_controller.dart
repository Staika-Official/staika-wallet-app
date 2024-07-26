import 'dart:async';

import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/login_usecase.dart';
import 'package:staika_app/presentation/components/alerts.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class LoginController extends BaseGetXController {
  final LoginAndOutUseCase useCase = LoginAndOutUseCase();
  final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();

  @override
  List<BaseUseCase> creationUseCase() {
    return [useCase];
  }

  Future<bool> login(SocialType socialType, {bool forceLogin = false}) async {
    final Completer<bool> completer = Completer();
    useCase.login(socialType, localSaveUseCase, forceLogin).then((loginStatus) async {
      switch (loginStatus) {
        case LoginStatus.created:
          await localSaveUseCase.saveSocialType(type: socialType);
          await localSaveUseCase.saveSignInStep(step: SignInStep.board);
          Get.offAllNamed(Routes.joinOnboard);
          break;
        case LoginStatus.terminationRequested:
          Get.toNamed(Routes.accountActivation);
          break;
        case LoginStatus.terminationCompleted:
          useCase.logout(type: socialType).then((value) {
            sendErrorMessage(Lang.current.withdrawn_account, title: Lang.current.please_confirm);
          });
          break;
        case LoginStatus.failed:
          sendErrorMessage(Lang.current.login_failed);
          break;
        case LoginStatus.missingEmailParameter:
          showCannotFindEmailAlert();
          break;
        case LoginStatus.success:
          await localSaveUseCase.saveSocialType(type: socialType);
          await localSaveUseCase.saveSignInStep(step: SignInStep.complete);
          if (!forceLogin) {
            Get.offAllNamed(Routes.coinList);
          }
          completer.complete(forceLogin);
          break;
        case LoginStatus.alreadyConnectedDevice:
          completer.complete(true);
          break;
        case LoginStatus.joinInProgress:
          await localSaveUseCase.saveSignInStep(step: SignInStep.terms);
          Get.offAllNamed(Routes.webWallet);
          break;
        case LoginStatus.successButNoWallet:
          await localSaveUseCase.saveSocialType(type: socialType);
          await localSaveUseCase.saveSignInStep(step: SignInStep.password);
          // Get.offAllNamed(Routes.joinCreationWalletPassword);
          Get.offAllNamed(Routes.webWallet);
          break;
        case LoginStatus.walletNeedToBeVerified:
          await localSaveUseCase.saveSocialType(type: socialType);
          await localSaveUseCase.saveSignInStep(step: SignInStep.keyVerification);
          Get.offAllNamed(Routes.verificationSecretKey);
          break;
      }
      if (!completer.isCompleted) completer.complete(false);
    }, onError: (error) {
      print(error);
    });

    return completer.future;
  }

  void cancelForceLogin() async {
    if (await GoogleSignIn().isSignedIn()) {
      GoogleSignIn().signOut();
    }
  }
}
