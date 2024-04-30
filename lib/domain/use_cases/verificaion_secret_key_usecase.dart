import 'dart:async';

import 'package:get/get.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';

enum FormStatus { empty, insufficient, sufficient }

enum ErrorStatus { basic, insufficient, notSame, sufficient }

enum EncryptionState { valid, malformed, incorrectPassword }

extension ErrorStatusExtension on ErrorStatus {
  String get toStr {
    // tododo
    switch (this) {
      case ErrorStatus.basic:
        return Lang.current.password_validation_info;
      case ErrorStatus.insufficient:
        return Lang.current.password_validation_info;
      case ErrorStatus.notSame:
        return Lang.current.password_validation_info;
      case ErrorStatus.sufficient:
        return Lang.current.password_validation_info;
    }
  }

  String get toAsset {
    // tododo
    switch (this) {
      case ErrorStatus.basic:
        return 'assets/images/icons/icon_password_default.svg';
      case ErrorStatus.insufficient:
        return 'assets/images/icons/icon_password_invalid.svg';
      case ErrorStatus.notSame:
        return 'assets/images/icons/icon_password_invalid.svg';
      case ErrorStatus.sufficient:
        return 'assets/images/icons/icon_password_valid.svg';
    }
  }
}

class VerificationSecretKeyUseCase extends BaseUseCase {
  final RegExp _regExp = RegExp(r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[!@#$%^&*()])[A-Za-z\d!@#$%^&*()]{8,16}$');
  final RxString _password = ''.obs;
  final Rx<FormStatus> _passwordFormStatus = Rx(FormStatus.empty);
  final RxBool isEnableNextStep = RxBool(false);
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();
  final WalletRepository _walletRepository = WalletRepositoryImpl();

  String getPassword() {
    return _password.value;
  }

  FormStatus updatePassword(String password) {
    _password.value = password;
    _passwordFormStatus.value = _verifyPassword(password);
    return _passwordFormStatus.value;
  }

  FormStatus _verifyPassword(String password) {
    if (password.isEmpty) {
      return FormStatus.empty;
    }
    if (!_regExp.hasMatch(password)) {
      return FormStatus.insufficient;
    }
    return FormStatus.sufficient;
  }

  Future<void> verifyWallet() async {
    final Completer<void> completer = Completer();

    final String? userId = await _localSaveUseCase.loadUaaId();

    getNetWorkHelper().execute<void>(
      (ct) => _walletRepository.verifyWallet(ct, userId!),
      (p0) {
        completer.complete();
      },
      isOverLapCheck: false,
      errorCallback: (error) => completer.completeError(error['errorMessage']),
    );

    return completer.future;
  }
}
