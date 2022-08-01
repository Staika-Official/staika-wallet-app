import 'package:dio/dio.dart';
import 'package:staika_app/data/models/sign_up_verify_email_model.dart';
import 'package:staika_app/data/repositories/base_repository_impl.dart';
import 'package:staika_app/domain/entity/sign_up_verify_email_entity.dart';
import 'package:staika_app/domain/entity/token_entity.dart';
import 'package:staika_app/domain/repositories/sign_up_verify_email_repo.dart';

class SignUpVerifyEmailConfirmRepositoryImpl extends BaseRepository implements SignUpVerifyEmailConfirmRepository{
  @override
  BaseUrl baseUrl = BaseUrl.uaa;

  @override
  Future<TokenEntity> verifyEmail(CancelToken cancelToken, SignUpVerifyEmailModel signUpVerifyEmailModel) {
    return getAPIClient().verifyEmail(cancelToken, signUpVerifyEmailModel);
  }
}