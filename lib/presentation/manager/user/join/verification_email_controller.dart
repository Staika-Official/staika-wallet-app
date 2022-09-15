import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/verification_email_usecase.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class VerificationEmailController extends BaseGetXController{
  final VerificationEmailUseCase useCase = VerificationEmailUseCase();

  final Rx<bool> isValidEmail = false.obs;

  late String email;


  @override
  void onInit() {
    super.onInit();
    useCase.setNetWorkDataHelper(getNetworkDataHelper());
  }

  setEmail(String email){
    this.email = email;
    isValidEmail.value = useCase.verification(email);
  }

  sendEmail() {
    useCase.sendEmail().then((waitTime) {
      RxEventBus.getInstance().postOneEvent(VerificationEmailEvent(email: email, waitTime: waitTime));
      Get.toNamed(Routes.joinVerificationEmailConfirm);
    }, onError: (err) => sendErrorMessage(err) );
  }

  @override
  List<BaseUseCase> creationUseCase() {
    return [useCase];
  }
}