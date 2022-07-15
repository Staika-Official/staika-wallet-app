import 'package:dio/dio.dart';
import 'package:staika_app/data/models/sign_in_social_model.dart';
import 'package:staika_app/domain/entity/token_entity.dart';

abstract class LoginRepository {
  Future<TokenEntity> sendToken(CancelToken token, SignInSocialModel model);
}
