import 'package:dio/dio.dart';
import 'package:staika_app/domain/entity/member_user_entity.dart';

abstract class MemberRepository {
  Future<MemberUserEntity> getMemberInfo(CancelToken token, String id);
}
