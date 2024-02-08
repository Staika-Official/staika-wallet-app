import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/creation_wallet_password_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class CreationWalletPasswordController extends BaseGetXController {
  final CreationWalletPasswordUseCase _useCase = CreationWalletPasswordUseCase();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();

  final Rx<FormStatus> passwordFormStatus = Rx(FormStatus.empty);
  final Rx<FormStatus> confirmPasswordFormStatus = Rx(FormStatus.empty);
  final RxBool hasConfirmed = RxBool(false);
  final RxBool isEnableNext = false.obs;
  final Rx<ErrorStatus> errorMsg = Rx(ErrorStatus.basic);
  final RxBool isOneTime = false.obs;
  final RxBool isInVerificationStep = false.obs;

  @override
  List<BaseUseCase> creationUseCase() {
    return [_useCase];
  }

  @override
  void onInit() async {
    super.onInit();
    addStreamSubscription(
        'isEnableNextStep',
        _useCase.isEnableNextStep().listen((isEnableNext) {
          this.isEnableNext.value = isEnableNext;
        }));
    addStreamSubscription(
        'getErrorStatus',
        _useCase.getErrorStatusStream().listen((event) {
          errorMsg.value = event;
        }));

    await _useCase.checkWallet().then((isVerified) {
      if (isVerified) {
        _localSaveUseCase.saveSignInStep(step: SignInStep.complete);
        Get.offAllNamed(Routes.coinList);
      } else {
        isInVerificationStep.value = true;
      }
    }).onError((error, stackTrace) async {
      Map<String, dynamic> e = error as Map<String, dynamic>;
      if (e['errorCode'] == 'NOT_SUPPORT_WALLET') {
        await _localSaveUseCase.saveSignInStep(step: SignInStep.init);
        Get.offAllNamed(Routes.coinList);
      }
    });
  }

  @override
  void onReady() {
    isOneTime.value = true;
  }

  @override
  void onClose() {
    isOneTime.value = false;
  }

  updatePassword(String password) {
    passwordFormStatus.value = _useCase.updatePassword(password);
  }

  updatePasswordConfirm(String password) {
    confirmPasswordFormStatus.value = _useCase.updateConfirmPassword(password);
  }

  updateConfirmation(String confirmation) {
    hasConfirmed.value = confirmation == Lang.current.confirmed.toLowerCase();
  }

  void nextStep() {
    _localSaveUseCase.savePassword(value: _useCase.getPassword());
    Get.offAllNamed(Routes.joinCreationWallet, arguments: {'inVerification': isInVerificationStep.value});
  }
}
