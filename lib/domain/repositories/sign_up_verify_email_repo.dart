import 'package:dio/dio.dart';
import 'package:staika_app/data/models/sign_up_verify_email_model.dart';
import 'package:staika_app/domain/entity/sign_up_verify_email_entity.dart';
import 'package:staika_app/domain/entity/token_entity.dart';

abstract class SignUpVerifyEmailRepository {
  Future<SignUpVerifyEmailEntity> postEmail(CancelToken cancelToken, SignUpVerifyEmailModel signUpVerifyEmailModel);
}

abstract class SignUpVerifyEmailConfirmRepository {
  Future<TokenEntity> verifyEmail(CancelToken cancelToken, SignUpVerifyEmailModel signUpVerifyEmailModel);
}