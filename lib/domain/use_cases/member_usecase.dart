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

  Future<MemberUserModel> getMemberUserInfo() async {
    final Completer<MemberUserModel> completer = Completer();
    final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
    String? id = await localSaveUseCase.loadId();
    helper.execute<MemberUserModel>((cancelToken) => _getMemberUserImpl.getMemberInfo(id ?? ""), (value) => completer.complete(value));
    return completer.future;
  }

  Future<String> getNickname() async {
    final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
    String? nickname = await localSaveUseCase.loadNickName();
    String? email = await localSaveUseCase.loadEmail();
    return (nickname == null || nickname == email) ? '스타이카 사용자' : nickname;
  }
}
