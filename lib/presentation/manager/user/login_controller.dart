import 'package:get/get.dart';
import 'package:staika_app/core/constants/social_type.dart';
import 'package:staika_app/domain/use_cases/login_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class LoginController extends BaseGetXController{
  final LoginUseCase useCase = LoginUseCase();

  LoginController(){
    useCase.setNetworkDataHelper(getNetworkDataHelper());
  }

  SocialType? _socialType;
  get socialType => _socialType;

  Future<bool> login(SocialType socialType) async{
    _socialType = socialType;
    return await useCase.login(socialType);
  }
}