import 'dart:async';
import 'package:staika_app/core/constants/enums.dart';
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

class VerificationEmailConfirmUseCase extends BaseUseCase{
  final SignUpVerifyEmailConfirmRepository _signUpVerifyEmailConfirmRepository = SignUpVerifyEmailConfirmRepositoryImpl();
  final GetWalletSecretKeyRepository _getWalletSecretKeyRepository = GetWalletSecretKeyRepositoryImpl();
  final UaaAccountRepoImpl _uaaAccountRepo = UaaAccountRepoImpl();

  late int _min, _sec;

  late TimerCallback _callback;

  setTimerCallback(TimerCallback callback){
    _callback = callback;
    _initTimer();
  }

  _initTimer(){
    Timer.periodic(const Duration(seconds: 1), (timer) {
      if(_sec == 0){
        if(_min == 0){
          timer.cancel();
        }else{
          _min--;
          _sec = 59;
        }
      }else{
        _sec--;
      }
      _setTimer();
    });
    _setTimer();
  }

  _setTimer(){
    String min = _min.toString();
    String sec = _sec.toString();
    if(_min < 10){
      min = '0$_min';
    }
    if(_sec < 10){
      sec = '0$_sec';
    }
    _callback('$min:$sec', _min != 0 || _sec != 0);
  }

  setWaitTime(int waitTime) {
    _min = (waitTime ~/ 60).toInt();
    _sec = waitTime - (_min * 60);
  }

  Future<int> validate(String email, String code) async{
    Completer<int> completer = Completer();
    SignUpVerifyEmailModel signUpVerifyEmailModel = SignUpVerifyEmailModel(email: email, code: code);
    getNetWorkHelper().execute<TokenEntity>((ct) => _signUpVerifyEmailConfirmRepository.verifyEmail(ct, signUpVerifyEmailModel),
        (tokenEntity){
          final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
          localSaveUseCase.saveEmail(email: email);
          switch(tokenEntity.statusCode){
            case ResponseStatus.success:
              localSaveUseCase.saveAccessToken(accessToken: tokenEntity.accessToken);
              localSaveUseCase.saveRefreshToken(refreshToken: tokenEntity.refreshToken);
              getNetWorkHelper().multiExecute((ct) => [_getWalletSecretKeyRepository.getWalletSecretKey(ct), _uaaAccountRepo.getUaaAccount(ct)],
                      (list){
                        WalletEntity walletEntity = (list[0] as WalletEntity);
                        localSaveUseCase.saveSecretKey(value: walletEntity.secretKey);
                        localSaveUseCase.savePublicKey(value: walletEntity.publicKey);

                        UserEntity userEntity = (list[1] as UserEntity);
                        localSaveUseCase.saveUaaID(id: userEntity.id.toString());
                        localSaveUseCase.saveNickname(nickname: userEntity.nickname);
                        localSaveUseCase.saveProfileImage(profileImageUrl: userEntity.profileImageUrl);
                        localSaveUseCase.saveIsCertified(authorities: userEntity.authorities);
                        localSaveUseCase.saveProviders(providers: userEntity.provider);
                        completer.complete(tokenEntity.statusCode);
                      },
                  error: (err) {
                    sendErrorMessage(err, type: ErrorViewType.confirm);
                  });
              break;
            case ResponseStatus.created:
              completer.complete(tokenEntity.statusCode);
              break;
          }
        },
        error: (err){
          sendErrorMessage(err, type: ErrorViewType.confirm);
        }
    );
    return completer.future;
  }
}