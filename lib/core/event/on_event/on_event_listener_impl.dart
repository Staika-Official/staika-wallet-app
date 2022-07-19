import 'package:get/get.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/27
/// Time: 6:15 오후
class OnEventSelectWalletItemModel implements OnEventListener<WalletItemModel> {
  final Rx<WalletItemModel> item;

  @override
  void onEvent(WalletItemModel e) {
    item.value = e;
    print('OnEventSelectWalletItemModel');
  }

  OnEventSelectWalletItemModel(this.item){
    RxEventBus.getInstance().oneEventRegisterListener<WalletItemModel>(this);
  }
}

class OnEventSelectSendModel implements OnEventListener<SendModel>{
  final Rx<SendModel> item;

  OnEventSelectSendModel(this.item){
    RxEventBus.getInstance().oneEventRegisterListener<SendModel>(this);
  }

  @override
  void onEvent(SendModel e) {
    item.value = e;
    print('OnEventSelectSendModel');
  }
}
class OnEventSecretKey implements OnEventListener<String>{
  final RxString secretKey;

  OnEventSecretKey(this.secretKey){
    RxEventBus.getInstance().oneEventRegisterListener<String>(this);
  }

  @override
  void onEvent(String e) {
    secretKey.value = e;
    print('OnEventSecretKey');
  }
}
