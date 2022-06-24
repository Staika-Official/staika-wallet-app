import 'package:get/get.dart';
import 'package:staika_app/domain/use_cases/verification_email_usecase.dart';

class VerificationEmailController extends GetxController {
  final VerificationEmailUseCase useCase = VerificationEmailUseCase();
  final Rx<bool> isValidEmail = false.obs;

  late String email;

  setEmail(String email){
    this.email = email;
    isValidEmail.value = useCase.verification(email);
  }
}