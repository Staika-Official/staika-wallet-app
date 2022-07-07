import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/domain/use_cases/creation_wallet_password_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class CreationWalletPasswordController extends BaseGetXController {
  final CreationWalletPasswordUseCase _useCase = CreationWalletPasswordUseCase();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();

  final Rx<FormStatus> passwordFormStatus = Rx(FormStatus.empty);
  final Rx<FormStatus> confirmPasswordFormStatus = Rx(FormStatus.empty);
  final RxBool isEnableNext = false.obs;
  final Rx<ErrorStatus> errorMsg = Rx(ErrorStatus.basic);
  final RxBool isOneTime = true.obs;

  @override
  void onInit() {
    super.onInit();
    _useCase.setNetworkDataHelper(getNetworkDataHelper());
    _useCase.isEnableNextStep().listen((isEnableNext) {
      this.isEnableNext.value = isEnableNext;
    });

    _useCase.getErrorStatusStream().listen((event) {
      errorMsg.value = event;
    });
  }

  @override
  void onReady() {
    isOneTime.value = false;
  }

  void oneTime(Function function) {
    isOneTime.value = true;
    Future.delayed(const Duration(seconds: 3), function());
  }

  updatePassword(String password) {
    passwordFormStatus.value = _useCase.updatePassword(password);
  }

  updatePasswordConfirm(String password) {
    confirmPasswordFormStatus.value = _useCase.updateConfirmPassword(password);
  }

  void nextStep() {
    _localSaveUseCase.saveSignInStep(step: SignInStep.finish);
    _localSaveUseCase.savePassword(value: _useCase.getPassword());
    _useCase.createWallet(_localSaveUseCase).then((value) => Get.offAllNamed(Routes.joinFinish));
  }
}
