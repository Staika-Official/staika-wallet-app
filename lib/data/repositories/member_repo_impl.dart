import 'package:staika_app/data/repositories/base_repository_jmpl.dart';
import 'package:staika_app/domain/entity/member_user_entity.dart';
import 'package:staika_app/domain/repositories/member_repo.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/11
/// Time: 6:12 오후
class GetMemberUserImpl extends BaseRepository implements GetMemberUser{
  @override
  BaseUrl baseUrl = BaseUrl.member;

  @override
  Future<MemberUserEntity> getUserInfo(String id) {
    return getAPIClient().getUserInfo(id);
  }

}