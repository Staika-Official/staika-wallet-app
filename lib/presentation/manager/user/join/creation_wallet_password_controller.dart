import 'package:get/get.dart';
import 'package:staika_app/domain/use_cases/creation_wallet_password_usecase.dart';

typedef InitCallback = void Function();

class CreationWalletPasswordController extends GetxController {
  CreationWalletPasswordController(this.initCallback);

  final InitCallback initCallback;
  final CreationWalletPasswordUseCase _useCase = CreationWalletPasswordUseCase();

  final Rx<FormStatus> passwordFormStatus = Rx(FormStatus.empty);
  final Rx<FormStatus> confirmPasswordFormStatus = Rx(FormStatus.empty);
  final RxBool isEnableNext = false.obs;
  final Rx<ErrorStatus> errorMsg = Rx(ErrorStatus.basic);

  @override
  void onInit() {
    Future.delayed(const Duration(milliseconds: 1), initCallback);

    _useCase.isEnableNextStep().listen((isEnableNext) {
      this.isEnableNext.value = isEnableNext;
    });

    _useCase.getErrorStatusStream().listen((event) {
      errorMsg.value = event;
    });
  }

  updatePassword(String password) {
    passwordFormStatus.value = _useCase.updatePassword(password);
  }

  updatePasswordConfirm(String password){
    confirmPasswordFormStatus.value = _useCase.updateConfirmPassword(password);
  }
}