import 'dart:async';

import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/data/repositories/member_repo_impl.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/11
/// Time: 6:15 오후
class MemberUseCase extends BaseUseCase {
  final MemberRepositoryImpl _getMemberUserImpl = MemberRepositoryImpl();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();

  Future<String> get nickname async {
    String? nickname = await _localSaveUseCase.loadNickName();
    String? email = await _localSaveUseCase.loadEmail();
    return (nickname == '' || nickname == null || nickname == email) ? '사용자' : nickname;
  }

  Future<MemberUserModel> getMemberUserInfo() async {
    final Completer<MemberUserModel> completer = Completer();
    final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
    String? id = await localSaveUseCase.loadUaaId();
    helper.execute<MemberUserModel>((cancelToken) => _getMemberUserImpl.getMemberInfo(cancelToken, id ?? ""), (value) => completer.complete(value));
    return completer.future;
  }
}
