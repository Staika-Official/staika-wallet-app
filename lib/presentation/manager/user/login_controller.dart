import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/data/repositories/shared_pref.dart';
import 'package:staika_app/domain/use_cases/login_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class LoginController extends BaseGetXController{
  final LoginUseCase useCase = LoginUseCase();

  LoginController(){
    useCase.setNetworkDataHelper(getNetworkDataHelper());
  }

  void login(SocialType socialType) async{
    RxEventBus.getInstance().postOneEvent(SocialTypeEvent(socialType));
    final bool login = await useCase.login(socialType);
    if(login){
      SharedPref.getInstance().saveData(PrefKey.signInStep, SignInStep.board.name);
      Get.toNamed(Routes.joinOnboard);
    }
  }
}