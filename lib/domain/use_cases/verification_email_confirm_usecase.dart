import 'dart:async';

import 'package:staika_app/core/constants/response_status.dart';
import 'package:staika_app/data/models/sign_up_verify_email_model.dart';
import 'package:staika_app/data/repositories/sign_up_verify_email_confirm_repo_impl.dart';
import 'package:staika_app/data/repositories/uaa_repo_impl.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/token_entity.dart';
import 'package:staika_app/domain/entity/uaa_user_entity.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';
import 'package:staika_app/domain/repositories/sign_up_verify_email_repo.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

typedef TimerCallback = void Function(String time, bool isValid);

class VerificationEmailConfirmUseCase extends BaseUseCase {
  final SignUpVerifyEmailConfirmRepository _signUpVerifyEmailConfirmRepository = SignUpVerifyEmailConfirmRepositoryImpl();
  final WalletRepository _walletRepository = WalletRepositoryImpl();
  final UaaAccountRepoImpl _uaaAccountRepo = UaaAccountRepoImpl();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();

  late int _min, _sec;

  late TimerCallback _callback;

  setTimerCallback(TimerCallback callback) {
    _callback = callback;
    _initTimer();
  }

  _initTimer() {
    Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_sec == 0) {
        if (_min == 0) {
          timer.cancel();
        } else {
          _min--;
          _sec = 59;
        }
      } else {
        _sec--;
      }
      _setTimer();
    });
    _setTimer();
  }

  _setTimer() {
    String min = _min.toString();
    String sec = _sec.toString();
    if (_min < 10) {
      min = '0$_min';
    }
    if (_sec < 10) {
      sec = '0$_sec';
    }
    _callback('$min:$sec', _min != 0 || _sec != 0);
  }

  setWaitTime(int waitTime) {
    _min = (waitTime ~/ 60).toInt();
    _sec = waitTime - (_min * 60);
  }

  Future<int> validate(String email, String code) async {
    Completer<int> completer = Completer();
    SignUpVerifyEmailModel signUpVerifyEmailModel = SignUpVerifyEmailModel(email: email, code: code);
    final String? userId = await _localSaveUseCase.loadUaaId();

    getNetWorkHelper().execute<TokenEntity>(
      (ct) => _signUpVerifyEmailConfirmRepository.verifyEmail(ct, signUpVerifyEmailModel),
      (tokenEntity) async {
        final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
        await localSaveUseCase.saveEmail(email: email);
        switch (tokenEntity.statusCode) {
          case ResponseStatus.success:
            await localSaveUseCase.saveAccessToken(accessToken: tokenEntity.accessToken);
            await localSaveUseCase.saveRefreshToken(refreshToken: tokenEntity.refreshToken);
            getNetWorkHelper().multiExecute(
              (ct) => [_walletRepository.getWallet(ct, userId!), _uaaAccountRepo.getUaaAccount(ct)],
              (list) async {
                WalletEntity walletEntity = (list[0] as WalletEntity);
                await localSaveUseCase.saveSecretKey(value: walletEntity.secretKey);
                await localSaveUseCase.savePublicKey(value: walletEntity.publicKey);

                UserEntity userEntity = (list[1] as UserEntity);
                await localSaveUseCase.saveUaaID(id: userEntity.id.toString());
                await localSaveUseCase.saveNickname(nickname: userEntity.nickname);
                await localSaveUseCase.saveProfileImage(profileImageUrl: userEntity.profileImageUrl);
                await localSaveUseCase.saveIsCertified(authorities: userEntity.authorities);
                await localSaveUseCase.saveProviders(providers: userEntity.provider);
                completer.complete(tokenEntity.statusCode);
              },
              errorCallback: (error) {
                completer.completeError(error);
              },
            );
            break;
          case ResponseStatus.created:
            completer.complete(tokenEntity.statusCode);
            break;
        }
      },
      errorCallback: (error) {
        completer.completeError(error);
      },
    );
    return completer.future;
  }
}
