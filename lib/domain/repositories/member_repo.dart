import 'package:dio/dio.dart';
import 'package:staika_app/data/models/member_user_model.dart';

abstract class MemberRepository {
  Future<MemberUserModel> getMemberInfo(CancelToken token, String id);
}
