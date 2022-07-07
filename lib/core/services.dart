import 'dart:collection';

import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/27
/// Time: 5:50 오후
class EventService extends GetxService {
  static EventService get to => Get.find();

  final SelectWalletModelEvent eventModel = SelectWalletModelEvent();
}

class AuthService extends GetxService {
  static AuthService get to => Get.find();
  final RxBool hasToken = RxBool(false);
  final Rx<SocialType> socialType = Rx(SocialType.EMPTY);
  final Rx<SignInStep> signInStep = Rx(SignInStep.init);
  final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();

  AuthService() {
    _checkHasToken().then((value) => hasToken.value = value);
    _socialType().then((value) => socialType.value = value);
    _signInStep().then((value) => signInStep.value = value);
  }

  Future<bool> _checkHasToken() async {
    String? at = await localSaveUseCase.loadAccessTokenData();
    String? rt = await localSaveUseCase.loadRefreshTokenData();
    return (at != null && rt != null);
  }


  Future<SignInStep> _signInStep() async {
    String? step = await localSaveUseCase.loadSignInStepData();
    if (step == null) {
      return Future.value(SignInStep.init);
    }
    return SignInStep.values.where((element) => element.name == step).first;
  }

  Future<SocialType> _socialType() async {
    String? socialType = await localSaveUseCase.loadSocialTypeData();
    if (socialType == null) {
      return Future.value(SocialType.EMPTY);
    }
    return SocialType.values.where((element) => element.name == socialType).first;
  }
}

class ControllerService extends GetxService {
  static ControllerService get to => Get.find();
  GetxController? _currentCallController;
  final Map<String, GetxController> _controllerStack = HashMap();

  void addController(String key, GetxController controller) {
    _controllerStack[key] = controller;
  }

  GetxController? getController(String key) {
    return _controllerStack[key];
  }

  void previousRouteCall(String key) {
    if (_controllerStack.containsKey(key)) {
      final GetxController getXController = _controllerStack[key]!;
      if (_currentCallController != null) {
        if (_currentCallController == getXController) {
          return;
        }
      }
      _currentCallController = _controllerStack[key]!;
      _currentCallController!.onReady();
    }
  }
}
