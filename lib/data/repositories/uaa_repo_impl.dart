import 'dart:io';

import 'package:dio/dio.dart';
import 'package:staika_app/data/models/member_update_model.dart';
import 'package:staika_app/data/models/sign_out_social_model.dart';
import 'package:staika_app/data/repositories/base_repository_impl.dart';
import 'package:staika_app/domain/entity/member_user_entity.dart';
import 'package:staika_app/domain/entity/uaa_user_entity.dart';
import 'package:staika_app/domain/repositories/uaa_repo.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/07
/// Time: 6:58 오후
class UaaAccountRepoImpl extends BaseRepository implements UaaAccountRepository {
  @override
  BaseUrl baseUrl = BaseUrl.uaa;

  @override
  Future<UserEntity> getUaaAccount(CancelToken token) {
    return getAPIClient().getUaaAccount(token);
  }

  @override
  Future<MemberUserEntity> updateMemberInfo(CancelToken token, String id, MemberUpdateModel memberUpdateModel) {
    return getAPIClient().updateMemberInfo(token, id, memberUpdateModel);
  }

  @override
  Future<MemberUserEntity> postProfileImage(CancelToken token, String id, FormData profileImage) {
    return getAPIClient().postProfileImage(token, id, profileImage);
  }

  @override
  Future<void> signOut(CancelToken token, SignOutSocialModel signOutSocialModel) {
    return getAPIClient().deleteSignOut(token, signOutSocialModel);
  }

  @override
  Future<void> withdrawAccount(CancelToken token) {
    final map = queriesMap;
    map['reason'] = 'APP_WITHDRAW';
    return getAPIClient().withdrawAccount(token, map);
  }
}
