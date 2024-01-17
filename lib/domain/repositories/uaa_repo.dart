import 'dart:io';

import 'package:dio/dio.dart';
import 'package:staika_app/data/models/member_update_model.dart';
import 'package:staika_app/data/models/platform_users_model.dart';
import 'package:staika_app/data/models/sign_out_social_model.dart';
import 'package:staika_app/domain/entity/member_user_entity.dart';
import 'package:staika_app/domain/entity/uaa_user_entity.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/07
/// Time: 6:59 오후
abstract class UaaAccountRepository {
  Future<UserEntity> getUaaAccount(CancelToken token);

  Future<List<PlatformUsersModel>> searchNickname(CancelToken token, String nickname);

  Future<MemberUserEntity> updateMemberInfo(CancelToken token, String id, MemberUpdateModel memberUpdateModel);

  Future<MemberUserEntity> postProfileImage(CancelToken token, String id, File file);

  Future<void> signOut(CancelToken token, SignOutSocialModel signOutSocialModel);

  Future<void> withdrawAccount(CancelToken token, String userId);
}
