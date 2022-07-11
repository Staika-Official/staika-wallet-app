import 'dart:async';

import 'package:staika_app/data/repositories/member_repo_impl.dart';
import 'package:staika_app/domain/entity/member_user_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/11
/// Time: 6:15 오후
class MemberUseCase extends BaseUseCase {
  final GetMemberUserImpl _getMemberUserImpl = GetMemberUserImpl();

  Future<MemberUserEntity> getMemberUserInfo() async {
    final Completer<MemberUserEntity> completer = Completer();
    final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
    String? id = await localSaveUseCase.loadIdData();
    helper.execute<MemberUserEntity>((cancelToken) => _getMemberUserImpl.getUserInfo(id ?? ""),
        (value) => completer.complete(value));
    return completer.future;
  }
}
