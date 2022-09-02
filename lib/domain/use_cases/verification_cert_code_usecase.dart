import 'dart:async';

import 'package:staika_app/data/models/verification_sms_model.dart';
import 'package:staika_app/data/repositories/verification_mobile_repo_impl.dart';
import 'package:staika_app/domain/entity/identity_entity.dart';
import 'package:staika_app/domain/repositories/verification_mobile_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';

class VerificationCertCodeUseCase extends BaseUseCase{
  final VerificationMobileRepository _repository = VerificationMobileRepositoryImpl();

  Future<IdentityEntity> verifyIdentityCode({required int requestId, required String code}){
    Completer<IdentityEntity> completer = Completer();
    VerificationSMSModel model = VerificationSMSModel(requestId: requestId, code: code);
    getNetWorkHelper().execute<IdentityEntity>((ct) => _repository.verifyMobileInfo(ct, model), (result){
      completer.complete(result);
    }, error: (err) {
      completer.completeError(err);
    });
    return completer.future;
  }
}