import 'package:get/get.dart';
import 'package:staika_app/core/constants/social_type.dart';
import 'package:staika_app/domain/use_cases/login_usecase.dart';

class LoginController extends GetxController {
  final LoginUseCase useCase = LoginUseCaseImpl();



  login(SocialType socialType) async{
    bool success = await useCase.login(socialType);
    if(success){

    }
  }
}