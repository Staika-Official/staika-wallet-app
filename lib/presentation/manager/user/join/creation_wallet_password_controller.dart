import 'dart:async';

import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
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
  final RxBool isOneTime = false.obs;
  final Rxn<StreamSubscription> _isEnableNextStepStream = Rxn<StreamSubscription>();
  final Rxn<StreamSubscription> _getErrorStatusStream = Rxn<StreamSubscription>();
  final Rxn<StreamSubscription> isOneTimeStream = Rxn<StreamSubscription>();

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_useCase);
  }

  @override
  void onInit() {
    super.onInit();
    _isEnableNextStepStream.value = _useCase.isEnableNextStep().listen((isEnableNext) {
      this.isEnableNext.value = isEnableNext;
    });

    _getErrorStatusStream.value = _useCase.getErrorStatusStream().listen((event) {
      errorMsg.value = event;
    });
  }

  @override
  void onReady() {
    isOneTime.value = true;
  }

  @override
  void onClose() {
    isOneTime.value = false;
    _isEnableNextStepStream.close();
    _getErrorStatusStream.close();
    isOneTimeStream.close();
  }

  updatePassword(String password) {
    passwordFormStatus.value = _useCase.updatePassword(password);
  }

  updatePasswordConfirm(String password) {
    confirmPasswordFormStatus.value = _useCase.updateConfirmPassword(password);
  }

  void nextStep() {
    _localSaveUseCase.savePassword(value: _useCase.getPassword());
    Get.offAllNamed(Routes.joinCreationWallet);

  }


}
