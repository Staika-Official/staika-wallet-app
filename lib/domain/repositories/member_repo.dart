import 'package:staika_app/domain/entity/member_user_entity.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/11
/// Time: 6:10 오후
abstract class GetMemberUser{
 Future<MemberUserEntity> getUserInfo(String id);
}