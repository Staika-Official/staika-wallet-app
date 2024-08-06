import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/firebase/remote_config.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/27
/// Time: 5:50 오후

class AuthService extends GetxService {
  static AuthService get to => Get.find();
  final RxBool hasToken = RxBool(false);
  final Rx<SocialType> socialType = Rx(SocialType.empty);
  final Rx<SignInStep> signInStep = Rx(SignInStep.init);
  final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
  bool _isForceUpdate = false;
  get isForceUpdate => _isForceUpdate;
  bool _hasUpdate = false;
  get hasUpdate => _hasUpdate;
  bool _underMaintenance = false;
  get underMaintenance => _underMaintenance;

  AuthService() {
    _checkHasToken().then((value) => hasToken.value = value);
    _socialType().then((value) => socialType.value = value);
    _signInStep().then((value) => signInStep.value = value);
    _updateCheck('latest_app_version').then((value) => _hasUpdate = value);
    _updateCheck('minimum_app_version').then((value) => _isForceUpdate = value);
    _underMaintenance = _checkMaintenance();
    print('_checkMaintenance() ${underMaintenance}');
  }

  postponeUpdate() {
    _hasUpdate = false;
  }

  Future<bool> _updateCheck(String key) async {
    dynamic remoteAppVersion = getConfig(dataType: ConfigType.string, configKey: key);
    PackageInfo packageInfo = await PackageInfo.fromPlatform();

    List<int> splitVersionString(String versionString) {
      return versionString.split('.').map((element) => int.parse(element)).toList();
    }

    List<int> minAppVersion = splitVersionString(remoteAppVersion);
    List<int> deviceAppVersion = splitVersionString(packageInfo.version);

    bool isUnderMinVersion = false;

    for (int i = 0; i < minAppVersion.length; i++) {
      if (minAppVersion[i] > deviceAppVersion[i]) {
        isUnderMinVersion = true;
        break;
      } else if (minAppVersion[i] < deviceAppVersion[i]) {
        break;
      }
    }
    return isUnderMinVersion;
  }

  Future<bool> _checkHasToken() async {
    String? at = await localSaveUseCase.loadAccessToken();
    String? rt = await localSaveUseCase.loadRefreshToken();
    return (at != null && rt != null);
  }

  Future<SignInStep> _signInStep() async {
    String? step = await localSaveUseCase.loadSignInStep();
    if (step == null) {
      return Future.value(SignInStep.init);
    }
    return SignInStep.values.where((element) => element.name == step).first;
  }

  Future<SocialType> _socialType() async {
    String? socialType = await localSaveUseCase.loadSocialType();
    if (socialType == null) {
      return Future.value(SocialType.empty);
    }
    return SocialType.values.where((element) => element.name == socialType).first;
  }

  bool _checkMaintenance() {
    bool underMaintenance = getConfig(dataType: ConfigType.bool, configKey: 'isUnderSystemMaintenance');
    return underMaintenance;
  }
}
