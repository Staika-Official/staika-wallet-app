import 'package:get/get.dart';
import 'package:staika_app/domain/use_cases/verification_email_confirm_usecase.dart';

class VerificationEmailConfirmController extends GetxController {
  final VerificationEmailConfirmUseCase _useCase = VerificationEmailConfirmUseCase();

  final RxString _time = RxString('');
  final RxBool _validConfirm = false.obs;
  final RxString _errorMsg = RxString('');

  get time => _time;
  get validConfirm => _validConfirm;
  get errorMsg => _errorMsg;

  bool _validTime = true;
  bool _validCode = false;
  late String _code;

  @override
  void onReady() {
    _useCase.setTimerCallback((time, isValid) {
      _time.value = time;
      _validTime = isValid;
      _validValue();
    });
  }
  setCode(String code) {
    _code = code;
    _validCode = _code.length >= 6;
    _validValue();
  }

  _validValue(){
    _validConfirm.value = _validTime && _validCode;

    if(!_validTime) {
      _errorMsg.value = '인증번호가 만료 되었습니다. 다시 시도해 주세요.';
    }
  }

  bool confirmCode(){
    // tempdodo
    if(_code != 'eztechfin'){
      _errorMsg.value = '인증번호가 유효하지 않습니다. 다시 시도해 주세요.';
    }
    return (_code == 'eztechfin');
    // tododo 인증처리
  }
}