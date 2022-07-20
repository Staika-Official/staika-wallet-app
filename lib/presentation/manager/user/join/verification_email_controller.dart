import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/domain/use_cases/verification_email_usecase.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';

class VerificationEmailController extends GetxController with NetworkState{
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

  sendEmail(Function(String errMsg) errFunc) async{
    int waitTime = await useCase.sendEmail(errFunc);
    RxEventBus.getInstance().postOneEvent(VerificationEmailEvent(email: email, waitTime: waitTime));
    Get.toNamed(Routes.joinVerificationEmailConfirm);
  }
}