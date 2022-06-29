import 'dart:collection';

import 'package:get/get.dart';
import 'package:staika_app/core/event/on_event/select_wallet_model_impl.dart';


/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/27
/// Time: 5:50 오후
class EventService extends GetxService {
  static EventService get to => Get.find();

  final SelectWalletModelEvent eventModel = SelectWalletModelEvent();


}

class ControllerService extends GetxService{
  static ControllerService get to => Get.find();

  final Map<String, GetxController> controllerStack = HashMap();
}
