import 'package:dio/dio.dart';
import 'package:staika_app/data/repositories/base_repository_impl.dart';
import 'package:staika_app/domain/entity/member_user_entity.dart';
import 'package:staika_app/domain/repositories/member_repo.dart';

class MemberRepositoryImpl extends BaseRepository implements MemberRepository {
  @override
  BaseUrl baseUrl = BaseUrl.member;

  @override
  Future<MemberUserEntity> getMemberInfo(CancelToken token, String id) {
    return getAPIClient().getMemberInfo(token, id, 'WALLET');
  }
}
