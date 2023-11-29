import 'dart:async';

import 'package:staika_app/data/models/verification_sms_model.dart';
import 'package:staika_app/data/repositories/verification_mobile_repo_impl.dart';
import 'package:staika_app/domain/entity/identity_entity.dart';
import 'package:staika_app/domain/repositories/verification_mobile_repo.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';

class VerificationCertCodeUseCase extends BaseUseCase {
  final VerificationMobileRepository _repository = VerificationMobileRepositoryImpl();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();

  Future<IdentityEntity> verifyIdentityCode({required int requestId, required String code}) async {
    Completer<IdentityEntity> completer = Completer();
    String? userId = await _localSaveUseCase.loadUaaId();
    if (userId == null) {
      completer.completeError(Lang.current.no_user_information);
    } else {
      VerificationSMSModel model = VerificationSMSModel(requestId: requestId, code: code);
      getNetWorkHelper().execute<IdentityEntity>((ct) => _repository.verifyMobileInfo(ct, userId, model), (result) {
        completer.complete(result);
      }, errorCallback: (error) {
        completer.completeError(error);
      });
    }
    return completer.future;
  }
}
