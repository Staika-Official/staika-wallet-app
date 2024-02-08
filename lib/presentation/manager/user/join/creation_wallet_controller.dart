import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/services.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/creation_wallet_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/11
/// Time: 11:33 오전
///
class CreationWalletController extends BaseGetXController {
  final CreationWalletUseCase _useCase = CreationWalletUseCase();
  final RxBool isInVerificationStep = false.obs;

  @override
  List<BaseUseCase> creationUseCase() {
    return [_useCase];
  }

  @override
  void onInit() {
    super.onInit();
    isInVerificationStep.value = Get.arguments['inVerification'] ?? false;
  }

  @override
  void onReady() async {
    super.onReady();
    await safeCreateWallet(1);
  }

  Future<void> createWallet() async {
    await _useCase.createWallet().then(
      (value) async {
        if (value) {
          // await LocalSaveUseCase().saveSignInStep(step: SignInStep.finish);
          // Get.offAllNamed(Routes.joinFinish);
        } else {
          getNetWorkState().value = NetWorkState.error;
        }
      },
      onError: (message) {
        sendErrorMessage(message);
      },
    );
  }

  Future<bool> keyIsValid() async {
    return await _useCase.encryptionIsValid();
  }

  Future<void> disableWallet() async {
    await _useCase.disableWallet().then(
          (_) {},
          onError: (message) => sendErrorMessage(message),
        );
  }

  Future<void> safeCreateWallet(int retryAttempt) async {
    await createWallet();
    if (retryAttempt < 3) {
      if (await keyIsValid()) {
        await LocalSaveUseCase().saveSignInStep(step: SignInStep.finish);
        Get.offAllNamed(Routes.joinFinish, arguments: {'inVerification': isInVerificationStep.value});
      } else {
        await disableWallet();
        if (retryAttempt == 1) {
          await safeCreateWallet(retryAttempt + 1);
        } else {
          getNetWorkState().value = NetWorkState.error;
        }
      }
    } else {
      getNetWorkState().value = NetWorkState.error;
    }
  }

  void laterReTry() {
    final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
    localSaveUseCase.removeAllData();
    AuthService.to.signInStep.value = SignInStep.init;
    Get.offAllNamed(Routes.init);
  }
}
