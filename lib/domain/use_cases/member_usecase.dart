import 'dart:async';
import 'dart:io';

import 'package:staika_app/data/models/member_update_model.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/data/models/sign_out_social_model.dart';
import 'package:staika_app/data/repositories/member_repo_impl.dart';
import 'package:staika_app/data/repositories/uaa_repo_impl.dart';
import 'package:staika_app/domain/entity/member_user_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/11
/// Time: 6:15 오후
class MemberUseCase extends BaseUseCase {
  final MemberRepositoryImpl _memberUserImpl = MemberRepositoryImpl();
  final UaaAccountRepoImpl _accountRepoImpl = UaaAccountRepoImpl();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();

  Future<String> get nickname async {
    String? nickname = await _localSaveUseCase.loadNickName();
    String email = await _localSaveUseCase.loadEmail() ?? '';
    return (nickname == '' || nickname == null || nickname == email) ? email.substring(0, email.indexOf('@')) : nickname;
  }

  Future<String> get profileImageUrl async {
    String? profileImage = await _localSaveUseCase.loadProfileImage();
    return profileImage ?? '';
  }

  Future<MemberUserModel> getMemberUserInfo() async {
    final Completer<MemberUserModel> completer = Completer();
    String? id = await _localSaveUseCase.loadUaaId();
    getNetWorkHelper().execute<MemberUserEntity>((cancelToken) => _memberUserImpl.getMemberInfo(cancelToken, id ?? ""), (user) async {
      await _localSaveUseCase.saveNickname(nickname: user.nickname);
      await _localSaveUseCase.saveProfileImage(profileImageUrl: user.profileImageUrl);
      return completer.complete(MemberUserModel.fromJson(user.toJson()));
    }, errorCallback: (error) => completer.completeError(error['errorMessage'] ?? error['error']));
    return completer.future;
  }

  Future<MemberUserEntity> updateMemberInfo(MemberUpdateModel user) async {
    final Completer<MemberUserEntity> completer = Completer();
    getNetWorkHelper().execute<MemberUserEntity>(
        (cancelToken) => _accountRepoImpl.updateMemberInfo(cancelToken, user.id.toString(), user),
        (user) async {
          await _localSaveUseCase.saveNickname(nickname: user.nickname);
          await _localSaveUseCase.saveProfileImage(profileImageUrl: user.profileImageUrl);
          completer.complete(user);
        },
        isOverLapCheck: false,
        errorCallback: (error) {
          completer.completeError(error['errorMessage']);
        });
    return completer.future;
  }

  Future<MemberUserEntity> postProfileImage(MemberUserModel user, File file) async {
    final Completer<MemberUserEntity> completer = Completer();
    getNetWorkHelper().execute<MemberUserEntity>((cancelToken) => _accountRepoImpl.postProfileImage(cancelToken, user.id.toString(), file), (user) {
      completer.complete(user);
    }, errorCallback: (error) => completer.completeError(error['errorMessage']));
    return completer.future;
  }

  Future<void> signOut() async {
    final Completer<void> completer = Completer();
    String? deviceId = await _localSaveUseCase.loadUuid();
    if (deviceId == null || deviceId.isEmpty) {
      completer.completeError(Lang.current.no_device_id);
    } else {
      SignOutSocialModel model = SignOutSocialModel(deviceId: deviceId);
      getNetWorkHelper()
          .execute<void>((cancelToken) => _accountRepoImpl.signOut(cancelToken, model), (isSuccess) => completer.complete(), errorCallback: (error) => completer.completeError(error['errorMessage']));
      return completer.future;
    }
  }
}
