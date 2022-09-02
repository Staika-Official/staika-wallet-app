import 'dart:async';

import 'package:staika_app/data/models/verification_user_model.dart';
import 'package:staika_app/data/repositories/verification_mobile_repo_impl.dart';
import 'package:staika_app/domain/entity/identity_entity.dart';
import 'package:staika_app/domain/repositories/verification_mobile_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';

class VerificationMobileUseCase extends BaseUseCase{
  final SendMobileRepository _repository = SendMobileRepositoryImpl();

  Future<IdentityEntity> sendIdentityCode(VerificationUserModel model){
    Completer<IdentityEntity> completer = Completer();
    getNetWorkHelper().execute<IdentityEntity>((ct) => _repository.postMobileInfo(ct, model), (entity) {
      completer.complete(entity);
    }, error: (err) {
      completer.completeError(err.toString());
    });
    return completer.future;
  }
}