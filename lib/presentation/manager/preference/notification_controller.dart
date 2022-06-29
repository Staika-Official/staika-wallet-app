import 'package:get/get.dart';

class NotificationController extends GetxController {
  final RxBool transactionNotification = false.obs;
  final RxBool eventNotification = false.obs;

  void toggleSwitch(newValue, type) {
    switch (type) {
      case "TRANS":
        transactionNotification.value = newValue;
        break;
      case "EVENT":
        eventNotification.value = newValue;
        break;
    }
  }
}
