import 'package:dio/dio.dart';
import 'package:staika_app/data/repositories/base_repository_impl.dart';
import 'package:staika_app/domain/repositories/login_repo.dart';

class AccountActivationRepositoryImpl extends BaseRepository implements AccountActivationRepository {
  @override
  BaseUrl baseUrl = BaseUrl.uaa;

  @override
  Future<void> activationAccount(CancelToken cancelToken, String userId) {
    return getAPIClient().activationAccount(cancelToken, userId);
  }
}
