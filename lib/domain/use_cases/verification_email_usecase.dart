import 'package:email_validator/email_validator.dart';

class VerificationEmailUseCase{
  late String _email;
  bool verification(String email){
    _email = email;
    return EmailValidator.validate(email);
  }
}