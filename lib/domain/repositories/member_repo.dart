import 'package:staika_app/data/models/user_model.dart';

abstract class MemberRepository {
  Future<UserModel> getMemberInfo(String id);
}
