import 'package:get/get.dart';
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

  Future<void> saveAccessToken({required String accessToken}) async {
    await _localRepository.sharedPrefSave(key: PrefKey.accessToken, value: accessToken);
  }

  Future<void> saveRefreshToken({required String refreshToken}) async {
    await _localRepository.sharedPrefSave(key: PrefKey.refreshToken, value: refreshToken);
  }

  Future<void> saveUaaID({required String id}) async {
    await _localRepository.sharedPrefSave(key: PrefKey.uaaId, value: id);
  }

  Future<void> saveFcmToken({required String fcmToken}) async {
    await _localRepository.sharedPrefSave(key: PrefKey.fcmToken, value: fcmToken);
  }

  Future<void> saveNickname({required String nickname}) async {
    await _localRepository.sharedPrefSave(key: PrefKey.nickname, value: nickname);
  }

  Future<void> saveProfileImage({required String profileImageUrl}) async {
    await _localRepository.sharedPrefSave(key: PrefKey.profileImage, value: profileImageUrl);
  }

  Future<void> saveEmail({required String email}) async {
    await _localRepository.sharedPrefSave(key: PrefKey.email, value: email);
  }

  Future<void> saveProviders({required String providers}) async {
    await _localRepository.sharedPrefSave(key: PrefKey.provider, value: providers);
  }

  Future<void> saveIsCertified({required List<String> authorities}) async {
    if (authorities.contains('ROLE_CERTIFIED_USER')) {
      await _localRepository.sharedPrefSave(key: PrefKey.certified, value: 'ROLE_CERTIFIED_USER');
    }
  }

  Future<void> saveSignInStep({required SignInStep step}) async {
    await _localRepository.sharedPrefSave(key: PrefKey.signInStep, value: step.name);
    AuthService.to.signInStep.value = step;
  }

  Future<void> saveSocialType({required SocialType type}) async {
    await _localRepository.sharedPrefSave(key: PrefKey.socialType, value: type.name);
    AuthService.to.socialType.value = type;
  }

  Future<void> saveAccessedPermissionOfCamera() async {
    await _localRepository.sharedPrefSave(key: PrefKey.permissionCamera, value: 'TRUE');
  }

  Future<void> saveDisplayCurrency({required Currency currency}) async {
    await _localRepository.sharedPrefSave(key: PrefKey.currency, value: currency.name);
  }

  Future<void> saveUuid({required String uuid}) async {
    await _localRepository.hiveSave(key: HiveKey.uuid, value: uuid);
  }

  Future<void> savePassword({required String value}) async {
    await _localRepository.hiveSave(key: HiveKey.password, value: value);
  }

  Future<void> savePublicKey({required String value}) async {
    await _localRepository.hiveSave(key: HiveKey.publicKey, value: value);
  }

  Future<void> saveSecretKey({required String value}) async {
    await _localRepository.hiveSave(key: HiveKey.secretKey, value: value);
  }

  Future<void> saveLocaleLanguageCode({required String value}) async {
    await _localRepository.hiveSave(key: HiveKey.localeLanguageCode, value: value);
  }

  Future<void> saveRPCRequestTime({String? dateTime}) async {
    await _localRepository.hiveSave(key: HiveKey.rpcRequestTime, value: dateTime);
  }

  Future<String?> loadUaaId() async {
    return await _localRepository.sharedPrefLoad(key: PrefKey.uaaId);
  }

  Future<String?> loadFcmToken() async {
    return await _localRepository.sharedPrefLoad(key: PrefKey.fcmToken);
  }

  Future<String?> loadAccessToken() async {
    return await _localRepository.sharedPrefLoad(key: PrefKey.accessToken);
  }

  Future<String?> loadRefreshToken() async {
    return await _localRepository.sharedPrefLoad(key: PrefKey.refreshToken);
  }

  Future<String?> loadNickName() async {
    return await _localRepository.sharedPrefLoad(key: PrefKey.nickname);
  }

  Future<String?> loadProfileImage() async {
    return await _localRepository.sharedPrefLoad(key: PrefKey.profileImage);
  }

  Future<String?> loadEmail() async {
    return await _localRepository.sharedPrefLoad(key: PrefKey.email);
  }

  Future<List<String>?> loadProviders() async {
    String? providers = await _localRepository.sharedPrefLoad(key: PrefKey.provider);
    return providers?.split(',').map((e) => e.trim()).toList();
  }

  Future<bool> loadIsCertified() async {
    String? certified = await _localRepository.sharedPrefLoad(key: PrefKey.certified);
    return ((certified != null) && certified.contains('ROLE_CERTIFIED_USER'));
  }

  Future<String?> loadSignInStep() async {
    return await _localRepository.sharedPrefLoad(key: PrefKey.signInStep);
  }

  Future<String?> loadSocialType() async {
    return await _localRepository.sharedPrefLoad(key: PrefKey.socialType);
  }

  Future<Currency> loadDisplayCurrency() async {
    return Currency.values.byName((await _localRepository.sharedPrefLoad(key: PrefKey.currency)) ?? (Get.locale?.languageCode == 'ko' ? Currency.krw.name : Currency.usd.name));
  }

  Future<bool> loadAlreadyAccessedPermissionOfCamera() async {
    String? value = await _localRepository.sharedPrefLoad(key: PrefKey.permissionCamera);
    return (value != null) && (value == 'TRUE');
  }

  Future<String?> loadUuid() async {
    return await _localRepository.hiveLoad(key: HiveKey.uuid);
  }

  Future<String?> loadPassword() async {
    return await _localRepository.hiveLoad(key: HiveKey.password);
  }

  Future<String?> loadSecretKey() async {
    return await _localRepository.hiveLoad(key: HiveKey.secretKey);
  }

  Future<String?> loadPublicKey() async {
    return await _localRepository.hiveLoad(key: HiveKey.publicKey);
  }

  Future<String?> loadLocaleLanguageCode() async {
    return await _localRepository.hiveLoad(key: HiveKey.localeLanguageCode);
  }

  Future<String?> loadRPCRequestTime() async {
    return await _localRepository.hiveLoad(key: HiveKey.rpcRequestTime);
  }

  void removeAllData() {
    _localRepository.sharedPrefRemove();
    _localRepository.hiveRemove();
  }

  void removeData() {
    _localRepository.removeEntry(PrefKey.certified);
    _localRepository.removeEntry(PrefKey.accessToken);
    _localRepository.removeEntry(PrefKey.refreshToken);
  }
}
