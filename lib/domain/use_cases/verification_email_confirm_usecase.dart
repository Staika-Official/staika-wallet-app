import 'dart:async';
import 'package:staika_app/core/constants/response_status.dart';
import 'package:staika_app/data/models/sign_up_verify_email_model.dart';
import 'package:staika_app/data/repositories/sign_up_verify_email_confirm_repo_impl.dart';
import 'package:staika_app/domain/entity/token_entity.dart';
import 'package:staika_app/domain/repositories/sign_up_verify_email_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

typedef TimerCallback = void Function(String time, bool isValid);

class VerificationEmailConfirmUseCase extends BaseUseCase{
  final SignUpVerifyEmailConfirmRepository signUpVerifyEmailConfirmRepository = SignUpVerifyEmailConfirmRepositoryImpl();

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

  Future<bool> validate(String email, String code, Function(String errMsg) errFunc) async{
    Completer<bool> completer = Completer();
    SignUpVerifyEmailModel signUpVerifyEmailModel = SignUpVerifyEmailModel(email: email, code: code);
    helper.execute<TokenEntity>((ct) => signUpVerifyEmailConfirmRepository.verifyEmail(ct, signUpVerifyEmailModel),
        (tokenEntity){
          if (tokenEntity.statusCode == ResponseStatus.success) {
            final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
            localSaveUseCase.saveEmail(email: email);
            localSaveUseCase.saveAccessToken(accessToken: tokenEntity.accessToken);
            localSaveUseCase.saveRefreshToken(refreshToken: tokenEntity.refreshToken);
          }
          completer.complete(true);
        },
        error: (err){
          errFunc(err);
        }
    );
    return completer.future;
  }
}