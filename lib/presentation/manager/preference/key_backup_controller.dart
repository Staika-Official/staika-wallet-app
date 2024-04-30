import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/verification_private_key_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class KeyBackupController extends BaseGetXController {
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();
  final VerificationPrivateKeyUseCase _verificationPrivateKeyUseCase = VerificationPrivateKeyUseCase();
  final TextEditingController passwordController = TextEditingController();
  final RxString _password = RxString('');
  final RxString privateKey = RxString('');
  RxBool get isValidPassword {
    RegExp regExp = RegExp(r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[!@#$%^&*()])[A-Za-z\d!@#$%^&*()]{8,16}$');
    return RxBool(regExp.hasMatch(_password.value));
  }

  @override
  List<BaseUseCase> creationUseCase() {
    return List.empty();
  }

  @override
  void onInit() async {
    super.onInit();
  }

  void updatePassword(String input) {
    _password.value = input;
  }

  void getPrivateKey() async {
    if (!isValidPassword.value) {
      sendErrorMessage(Lang.current.incorrect_password);
      return;
    }
    String encryptedSecretKey = await _localSaveUseCase.loadSecretKey() ?? '';
    String email = await _localSaveUseCase.loadEmail() ?? '';
    print(encryptedSecretKey);
    String? _decryptedKey = _verificationPrivateKeyUseCase.decrypt(encryptedSecretKey, email, _password.value);
    if (_decryptedKey == null) {
      sendErrorMessage(Lang.current.incorrect_password);
    } else {
      privateKey.value = _decryptedKey;
    }
  }

  void copyPrivateKey() {
    Clipboard.setData(ClipboardData(text: privateKey.value));
  }
}
