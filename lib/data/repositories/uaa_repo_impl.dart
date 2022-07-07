import 'package:staika_app/data/repositories/base_repository_jmpl.dart';
import 'package:staika_app/domain/entity/uaa_user_entity.dart';
import 'package:staika_app/domain/repositories/uaa_repo.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/07
/// Time: 6:58 오후
class UaaAccountRepoImpl extends BaseRepository implements UaaAccountRepository{

  @override
  BaseUrl baseUrl = BaseUrl.uaa;

  @override
  Future<UserEntity> getUaaAccount() {
    return getAPIClient().getUaaAccount();
  }

}