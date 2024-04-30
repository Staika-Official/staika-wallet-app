import 'dart:async';

import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart' as rx;
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';

enum FormStatus { empty, insufficient, sufficient }

enum ErrorStatus { basic, insufficient, notSame, sufficient }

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

class CreationWalletPasswordUseCase extends BaseUseCase {
  final RegExp _regExp = RegExp(r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[!@#$%^&*()])[A-Za-z\d!@#$%^&*()]{8,16}$');
  final RxString _password = ''.obs;
  final RxString _confirmPassword = ''.obs;
  final Rx<FormStatus> _passwordFormStatus = Rx(FormStatus.empty);
  final Rx<ErrorStatus> _errorStatus = Rx(ErrorStatus.basic);
  final WalletRepository _walletRepository = WalletRepositoryImpl();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();

  late Stream<bool> _isSamePassword;

  CreationWalletPasswordUseCase() {
    _isSamePassword = rx.CombineLatestStream.combine2<String, String, bool>(_password.stream, _confirmPassword.stream, (a, b) => a == b);
  }

  Stream<bool> isEnableNextStep() {
    return rx.CombineLatestStream.combine2<FormStatus, bool, bool>(_passwordFormStatus.stream, _isSamePassword, (status, isSame) {
      _setErrorState(isSame, status);
      return status == FormStatus.sufficient && isSame;
    });
  }

  Stream<ErrorStatus> getErrorStatusStream() {
    return _errorStatus.stream;
  }

  String getPassword() {
    return _password.value;
  }

  _setErrorState(bool isSame, FormStatus status) {
    if (isSame) {
      switch (status) {
        case FormStatus.empty:
          _errorStatus.value = ErrorStatus.basic;
          break;
        case FormStatus.insufficient:
          _errorStatus.value = ErrorStatus.insufficient;
          break;
        case FormStatus.sufficient:
          _errorStatus.value = ErrorStatus.sufficient;
          break;
      }
    } else {
      _errorStatus.value = ErrorStatus.notSame;
    }
  }

  FormStatus updatePassword(String password) {
    _password.value = password;
    _passwordFormStatus.value = _verifyPassword(password);
    return _passwordFormStatus.value;
  }

  FormStatus updateConfirmPassword(String password) {
    _confirmPassword.value = password;
    if (_password.value != _confirmPassword.value) return FormStatus.insufficient;
    return _verifyPassword(password);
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

  Future<bool> checkWallet() async {
    Completer<bool> completer = Completer();
    String? userId = await _localSaveUseCase.loadUaaId();
    getNetWorkHelper().execute<WalletEntity>((ct) => _walletRepository.getWallet(ct, userId!), (WalletEntity model) async {
      await _localSaveUseCase.saveSignInStep(step: SignInStep.init);
      if (model.verified) {
        completer.complete(true);
      } else {
        completer.complete(false);
      }
    }, errorCallback: (error) {
      completer.completeError(error);
    });

    return completer.future;
  }
}
