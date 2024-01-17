import 'dart:async';

import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart' as rx;
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/verification_cert_code_usecase.dart';
import 'package:staika_app/domain/use_cases/verification_mobile_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class VerificationCertCodeController extends BaseGetXController {
  final VerificationCertCodeUseCase _verificationCertCodeUseCase = VerificationCertCodeUseCase();
  final VerificationMobileUseCase _verificationMobileUseCase = VerificationMobileUseCase();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();

  final RxString errorMsg = ''.obs;
  final RxString _certCode = ''.obs;
  final RxBool isFormValid = false.obs;
  final Rx<Duration> countdownTime = const Duration().obs;

  int _requestId = -1;
  Timer _timer = Timer.periodic(const Duration(seconds: 1), (timer) {});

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

    isFormValid.bindStream(rx.CombineLatestStream.combine2<String, Duration, bool>(_certCode.stream, countdownTime.stream, (code, count) => (code.length == 6) && (count.inSeconds != 0)));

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
    _certCode.value = code;
  }

  void next(successCallback) {
    isFormValid.value = false;

    _verificationCertCodeUseCase.verifyIdentityCode(requestId: _requestId, code: _certCode.value).then((value) async {
      await _localSaveUseCase.saveIsCertified(authorities: ['ROLE_CERTIFIED_USER']);
      successCallback();
      Get.until((route) => Get.currentRoute == Routes.verificationTerm);
      RxEventBus.getInstance().postEvent(SelfAuthenticationEvent());
    }, onError: (error) {
      sendErrorMessage(error['errorMessage']);
    });
  }

  void resendIdentityCode() {
    _verificationMobileUseCase.sendIdentityCode(Get.arguments['model']).then((value) {
      _requestId = Get.arguments['requestId'];
      _startTimer();
    }, onError: (error) {
      sendErrorMessage(error['errorMessage']);
    });
  }

  void _startTimer() {
    _timer.cancel();
    errorMsg.value = '';
    countdownTime.value = const Duration(minutes: 3);

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      countdownTime.value = countdownTime.value - const Duration(seconds: 1);
      if (countdownTime.value.inSeconds == 0) {
        timer.cancel();
        errorMsg.value = '인증번호가 만료 되었습니다. 다시 시도해주세요.';
      }
    });
  }
}
