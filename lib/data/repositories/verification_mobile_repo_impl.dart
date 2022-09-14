import 'package:dio/dio.dart';
import 'package:staika_app/data/models/verification_sms_model.dart';
import 'package:staika_app/data/models/verification_user_model.dart';
import 'package:staika_app/data/repositories/base_repository_impl.dart';
import 'package:staika_app/domain/entity/identity_entity.dart';
import 'package:staika_app/domain/repositories/verification_mobile_repo.dart';

class SendMobileRepositoryImpl extends BaseRepository implements SendMobileRepository{
  @override
  BaseUrl baseUrl = BaseUrl.uaa;

  @override
  Future<IdentityEntity> postMobileInfo(CancelToken cancelToken, String userId, VerificationUserModel verificationUserModel) {
    return getAPIClient().sendMobile(cancelToken, userId, verificationUserModel);
  }
}

class VerificationMobileRepositoryImpl extends BaseRepository implements VerificationMobileRepository{
  @override
  BaseUrl baseUrl = BaseUrl.uaa;

  @override
  Future<IdentityEntity> verifyMobileInfo(CancelToken cancelToken, String userId, VerificationSMSModel verificationSMSModel) {
    return getAPIClient().verifyMobile(cancelToken, userId, verificationSMSModel);
  }
}