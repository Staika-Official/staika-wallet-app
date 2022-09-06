import 'package:dio/dio.dart';
import 'package:staika_app/data/models/verification_sms_model.dart';
import 'package:staika_app/data/models/verification_user_model.dart';
import 'package:staika_app/domain/entity/identity_entity.dart';

abstract class SendMobileRepository{
  Future<IdentityEntity> postMobileInfo(CancelToken cancelToken, String userId, VerificationUserModel verificationUserModel);
}

abstract class VerificationMobileRepository{
  Future<IdentityEntity> verifyMobileInfo(CancelToken cancelToken, String userId, VerificationSMSModel verificationSMSModel);
}