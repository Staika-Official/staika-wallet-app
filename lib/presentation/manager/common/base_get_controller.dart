import 'package:get/get.dart';
import 'package:staika_app/presentation/components/mixin/network_data_helper.dart';
import 'package:staika_app/presentation/manager/common/get_service.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/24
/// Time: 10:50 오전
class NetworkGetXController extends GetxController with NetworkState{


  @override
  void onClose() {
    if (ControllerService.to.controllerStack.containsKey(Get.previousRoute)) {
      ControllerService.to.controllerStack[Get.previousRoute]?.onReady();
    }
    super.onClose();

  }
}