import 'package:staika_app/data/models/sign_in_social_model.dart';
import 'package:staika_app/data/repositories/base_repository_impl.dart';
import 'package:staika_app/domain/entity/token_entity.dart';
import 'package:staika_app/domain/repositories/login_repo.dart';

class LoginRepositoryImpl extends BaseRepository implements LoginRepository {
  @override
  Future<TokenEntity> sendToken(SignInSocialModel model) {
    return getAPIClient(needToken: false).postToken(model);
  }

  @override
  BaseUrl baseUrl = BaseUrl.uaa;
}
