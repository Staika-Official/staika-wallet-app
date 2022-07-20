import 'dart:async';

import 'package:get/get.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';
import 'package:staika_app/core/services.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/24
/// Time: 10:50 오전
abstract class BaseGetXController extends GetxController with NetworkState  {
  List<BaseUseCase> _useCases = [];
  StreamSubscription? keyboardSubscription;


  List<BaseUseCase> creationUseCase(List<BaseUseCase> list);

  getUseCase(BaseUseCase useCase) {
    return _useCases.elementAt(_useCases.indexOf(useCase));
  }

  sendErrorMessage(String message){
    final ErrorMessageEvent event = ErrorMessageEvent(message);
    RxEventBus.getInstance().postEvent(event);
  }

  @override
  void onInit() {
    super.onInit();
    _useCases = creationUseCase(_useCases);
    for (var element in _useCases) {
      element.setNetWorkDataHelper(getNetworkDataHelper());
    }
  }

  @override
  void onClose() {
    keyboardSubscription?.cancel();
    ControllerService.to.previousRouteCall(Get.previousRoute);
    getNetworkDataHelper().cancelAll();
    super.onClose();
  }

}
