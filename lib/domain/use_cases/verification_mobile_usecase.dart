import 'dart:async';

import 'package:staika_app/data/models/verification_user_model.dart';
import 'package:staika_app/data/repositories/verification_mobile_repo_impl.dart';
import 'package:staika_app/domain/entity/identity_entity.dart';
import 'package:staika_app/domain/repositories/verification_mobile_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';

class VerificationMobileUseCase extends BaseUseCase {
  final SendMobileRepository _repository = SendMobileRepositoryImpl();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();

  Future<IdentityEntity> sendIdentityCode(VerificationUserModel model) async {
    Completer<IdentityEntity> completer = Completer();
    String? userId = await _localSaveUseCase.loadUaaId();
    if (userId == null) {
      completer.completeError(Lang.current.no_user_information);
    } else {
      getNetWorkHelper().execute<IdentityEntity>((ct) => _repository.postMobileInfo(ct, userId, model), (entity) {
        completer.complete(entity);
      }, errorCallback: (error) {
        completer.completeError(error);
      });
    }
    return completer.future;
  }
}
