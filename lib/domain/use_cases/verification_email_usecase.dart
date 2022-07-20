import 'dart:async';
import 'dart:developer';

import 'package:email_validator/email_validator.dart';
import 'package:staika_app/data/models/sign_up_verify_email_model.dart';
import 'package:staika_app/data/repositories/sign_up_verify_email_repo_impl.dart';
import 'package:staika_app/domain/entity/sign_up_verify_email_entity.dart';
import 'package:staika_app/domain/repositories/sign_up_verify_email_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';

class VerificationEmailUseCase extends BaseUseCase{
  final SignUpVerifyEmailRepository repository = SignUpVerifyEmailRepositoryImpl();

  late String _email;
  bool verification(String email){
    _email = email;
    return EmailValidator.validate(email);
  }

  Future<int> sendEmail(Function(String errMsg) errFunc){
    Completer<int> completer = Completer();
    SignUpVerifyEmailModel signUpVerifyEmailModel = SignUpVerifyEmailModel(email: _email);
    helper.execute<SignUpVerifyEmailEntity>(
            (ct) => repository.postEmail(ct, signUpVerifyEmailModel),
            (signUpVerifyEmailEntity) {
              completer.complete(signUpVerifyEmailEntity.remainingSeconds);
            },
            error: (err) {
              print('sendMail Error : $err');
              errFunc(err);
            });

    return completer.future;
  }
}