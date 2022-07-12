import 'package:staika_app/data/models/user_model.dart';
import 'package:staika_app/data/repositories/base_repository_impl.dart';
import 'package:staika_app/domain/repositories/member_repo.dart';

class MemberRepositoryImpl extends BaseRepository implements MemberRepository {
  @override
  BaseUrl baseUrl = BaseUrl.member;

  @override
  Future<UserModel> getMemberInfo(String id) {
    return getAPIClient().getMemberInfo(id);
  }
}
