import 'package:get/get.dart';
import 'package:staika_app/core/constants/response_status.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/verification_email_confirm_usecase.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class VerificationEmailConfirmController extends BaseGetXController implements OnEventListener<VerificationEmailEvent>{
  final VerificationEmailConfirmUseCase _useCase = VerificationEmailConfirmUseCase();

  final RxString _time = RxString('');
  final RxBool _validConfirm = false.obs;
  final RxString _errorMsg = RxString('');

  final RxString _email = RxString('');
  get email => _email;

  get time => _time;
  get validConfirm => _validConfirm;
  get errorMsg => _errorMsg;

  bool _validTime = true;
  bool _validCode = false;
  late String _code;

  @override
  onInit(){
    super.onInit();
    // _useCase.setNetWorkDataHelper(getNetworkDataHelper());
    RxEventBus.getInstance().oneEventRegisterListener(this);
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

  confirmCode() async{
    _useCase.validate(_email.value, _code).then((statusCode) {
      if(statusCode == ResponseStatus.created){
        Get.offAndToNamed(Routes.joinCreationWalletPassword);
      }else if(statusCode == ResponseStatus.success){
        Get.offAndToNamed(Routes.joinFinish);
      }
    },onError: (error) => sendErrorMessage(error));
  }

  @override
  void onEvent(VerificationEmailEvent e) {
    _email.value = e.email;
    _useCase.setWaitTime(e.waitTime);
    _useCase.setTimerCallback((time, isValid) {
      _time.value = time;
      _validTime = isValid;
      _validValue();
    });
  }

  @override
  List<BaseUseCase> creationUseCase() {
    return [_useCase];
  }
}