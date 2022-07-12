import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/services.dart';
import 'package:staika_app/data/repositories/local_repository.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/07
/// Time: 10:08 오전
///
class LocalSaveUseCase {
  final LocalRepository _localRepository = LocalRepository();

  void saveAccessToken({required String accessToken}) {
    _localRepository.sharedPrefSave(key: PrefKey.accessToken, value: accessToken);
  }

  void saveRefreshToken({required String refreshToken}) {
    _localRepository.sharedPrefSave(key: PrefKey.refreshToken, value: refreshToken);
  }

  void saveUaaID({required String id}) {
    _localRepository.sharedPrefSave(key: PrefKey.uaaId, value: id);
  }

  void saveEmail({required String email}) {
    _localRepository.sharedPrefSave(key: PrefKey.email, value: email);
  }

  void saveSignInStep({required SignInStep step}) {
    _localRepository.sharedPrefSave(key: PrefKey.signInStep, value: step.name);
    AuthService.to.signInStep.value = step;
  }

  void saveSocialType({required SocialType type}) {
    _localRepository.sharedPrefSave(key: PrefKey.socialType, value: type.name);
    AuthService.to.socialType.value = type;
  }

  void savePassword({required String value}) {
    _localRepository.hiveSave(key: HiveKey.password, value: value);
  }

  void savePublicKey({required String value}) {
    _localRepository.hiveSave(key: HiveKey.publicKey, value: value);
  }

  void saveSecretKey({required String value}) {
    _localRepository.hiveSave(key: HiveKey.secretKey, value: value);
  }

  Future<String?> loadIdData() {
    return _localRepository.sharedPrefLoad(key: PrefKey.uaaId);
  }

  Future<String?> loadFcmTokenData() {
    return _localRepository.sharedPrefLoad(key: PrefKey.fcmToken);
  }

  Future<String?> loadAccessTokenData() {
    return _localRepository.sharedPrefLoad(key: PrefKey.accessToken);
  }

  Future<String?> loadRefreshTokenData() {
    return _localRepository.sharedPrefLoad(key: PrefKey.refreshToken);
  }

  Future<String?> loadUaaID() {
    return _localRepository.sharedPrefLoad(key: PrefKey.uaaId);
  }

  Future<String?> loadEmailData() {
    return _localRepository.sharedPrefLoad(key: PrefKey.email);
  }

  Future<String?> loadPasswordData() {
    return _localRepository.hiveLoad(key: HiveKey.password);
  }

  Future<String?> loadSignInStepData() {
    return _localRepository.sharedPrefLoad(key: PrefKey.signInStep);
  }

  Future<String?> loadSocialTypeData() {
    return _localRepository.sharedPrefLoad(key: PrefKey.socialType);
  }

  void allRemoveData() {
    _localRepository.sharedPrefRemove();
    _localRepository.hiveRemove();
  }
}
