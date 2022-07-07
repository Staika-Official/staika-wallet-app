import 'dart:async';

import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart' as RX;
import 'package:staika_app/data/models/wallet_secretkey_moel.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/wallet_entitiy.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

enum FormStatus { empty, insufficient, sufficient }

enum ErrorStatus { basic, insufficient, notSame, sufficient }

extension ErrorStatusExtension on ErrorStatus {
  String get toStr {
    // tododo
    switch (this) {
      case ErrorStatus.basic:
        return '8~16자로 영문, 숫자, 특수문자를 조합해주세요.';
      case ErrorStatus.insufficient:
        return '8~16자로 영문, 숫자, 특수문자를 조합해주세요.';
      case ErrorStatus.notSame:
        return '8~16자로 영문, 숫자, 특수문자를 조합해주세요.';
      case ErrorStatus.sufficient:
        return '8~16자로 영문, 숫자, 특수문자를 조합해주세요.';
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

class CreationWalletPasswordUseCase {
  final RegExp regExp =
      RegExp(r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[$@$!%*#?&])[A-Za-z\d$@$!%*#?&]{8,16}$');
  final RxString _password = ''.obs;
  final RxString _confirmPassword = ''.obs;
  final Rx<FormStatus> _passwordFormStatus = Rx(FormStatus.empty);
  final Rx<ErrorStatus> _errorStatus = Rx(ErrorStatus.basic);
  late NetworkDataHelper helper;
  late Stream<bool> _isSamePassword;
  final CreateWalletRepository _createWalletRepository = CreateWalletRepositoryImpl();
  final PostWalletSecretKeyRepository _postWalletSecretKeyRepository = PostWalletSecretKeyRepositoryImpl();

  CreationWalletPasswordUseCase() {
    _isSamePassword = RX.CombineLatestStream.combine2<String, String, bool>(
        _password.stream, _confirmPassword.stream, (a, b) => a == b);
  }
  void setNetworkDataHelper (NetworkDataHelper networkDataHelper){
    helper = networkDataHelper;
  }

  Stream<bool> isEnableNextStep() {
    return RX.CombineLatestStream.combine2<FormStatus, bool, bool>(
        _passwordFormStatus.stream, _isSamePassword, (status, isSame) {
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
    return _verifyPassword(password);
  }

  FormStatus _verifyPassword(String password) {
    if (password.isEmpty) {
      return FormStatus.empty;
    }
    if (!regExp.hasMatch(password)) {
      return FormStatus.insufficient;
    }
    return FormStatus.sufficient;
  }

  Future<bool> createWallet(LocalSaveUseCase localSaveUseCase){
    final Completer<bool> completer = Completer();
    helper.execute<WalletEntity>((cancelToken) => _createWalletRepository.createWallet(), (wallet) {
      localSaveUseCase.savePublicKey(value: wallet.publicKey);
      localSaveUseCase.saveSecretKey(value: wallet.secretKey);

      //fixme: 시크릿키 암호화 필요
      helper.execute((cancelToken) {
        final WalletSecretKeyModel model = WalletSecretKeyModel(secretKey: wallet.secretKey);
        return _postWalletSecretKeyRepository.postWalletSecretKey(wallet.publicKey, model);
      } , (value) {
        completer.complete(true);
      });

    });
    return completer.future;
  }

}
