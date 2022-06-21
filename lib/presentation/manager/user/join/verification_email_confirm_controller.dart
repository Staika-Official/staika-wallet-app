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
  }

  confirmCode(){
    // 인증만료...?
    // 인증코드불일치
  }
}