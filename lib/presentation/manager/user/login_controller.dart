import 'package:get/get.dart';
import 'package:staika_app/core/constants/social_type.dart';
import 'package:staika_app/domain/use_cases/login_usecase.dart';

class LoginController extends GetxController {
  final LoginUseCase useCase = LoginUseCase();

  SocialType? _socialType;
  get socialType => _socialType;

  Future<bool> login(SocialType socialType) async{
    _socialType = socialType;
    return await useCase.login(socialType);
  }
}