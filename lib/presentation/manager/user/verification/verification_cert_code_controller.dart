import 'dart:async';
import 'package:get/get.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/verification_cert_code_usecase.dart';
import 'package:staika_app/domain/use_cases/verification_mobile_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class VerificationCertCodeController extends BaseGetXController {
  final VerificationCertCodeUseCase _verificationCertCodeUseCase = VerificationCertCodeUseCase();
  final VerificationMobileUseCase _verificationMobileUseCase = VerificationMobileUseCase();
  int _requestId = -1;

  RxString errorMsg = ''.obs;
  String _certCode = '';
  final RxBool isFormValid = false.obs;

  Timer _timer = Timer.periodic(const Duration(seconds: 1), (timer) {});
  final Rx<Duration> countdownTime = const Duration().obs;

  RxString get countdownString {
    String formatCounter(counterString) => counterString.toString().padLeft(2, '0');
    String minutes = formatCounter(countdownTime.value.inMinutes);
    String seconds = formatCounter(countdownTime.value.inSeconds.remainder(60));
    return '$minutes:$seconds'.obs;
  }

  @override
  List<BaseUseCase> creationUseCase() {
    return [_verificationCertCodeUseCase, _verificationMobileUseCase];
  }

  @override
  void onInit() {
    super.onInit();
    _requestId = Get.arguments['requestId'];
  }

  @override
  void onReady() {
    _startTimer();
    super.onReady();
  }

  @override
  void onClose() {
    _timer.cancel();
    super.onClose();
  }

  void updateCertCode(String code) {
    _certCode = code;
    _update();
  }

  void next(successCallback){
    isFormValid.value = false;

    // fixme api 동작 후 삭제
    if(_certCode != '111111'){
      errorMsg.value = '인증번호가 유효하지않습니다. 다시 시도해주세요.';
      return;
    }

    _verificationCertCodeUseCase.verifyIdentityCode(requestId: _requestId, code: _certCode).then((value) {

    }, onError: (err) {
      // fixme api 동작 후 해제
      // sendErrorMessage(err);
      successCallback();
    });
  }

  _update(){
    isFormValid.value = (_certCode.length == 6) && (countdownTime.value.inSeconds != 0);
  }

  void resendIdentityCode(){
    _verificationMobileUseCase.sendIdentityCode(Get.arguments['model']).then((value) {
      _requestId = Get.arguments['requestId'];
      _startTimer();
    }, onError: (err){
      // fixme api 동작 후 해제 및 변경
      // sendErrorMessage(err);
      _startTimer();
    });
  }

  void _startTimer() {
    _timer.cancel();
    errorMsg.value = '';
    countdownTime.value = const Duration(minutes: 3);
    _update();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      countdownTime.value = countdownTime.value - const Duration(seconds: 1);
      if (countdownTime.value.inSeconds == 0) {
        timer.cancel();
        _update();
        errorMsg.value = '인증번호가 만료 되었습니다. 다시 시도해주세요.';
      }
    });
  }
}
