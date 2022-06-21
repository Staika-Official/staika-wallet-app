import 'dart:async';

typedef TimerCallback = void Function(String time, bool isValid);

class VerificationEmailConfirmUseCase{
  late int _min, _sec;
  late Timer _timer;

  late TimerCallback _callback;

  setTimerCallback(TimerCallback callback){
    _callback = callback;
    _initTimer();
  }

  _initTimer(){
    // tempdodo
    _min = 0;
    _sec = 10;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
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
}