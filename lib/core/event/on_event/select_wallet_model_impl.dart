import 'package:logger/logger.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/27
/// Time: 6:15 오후
class SelectWalletModelEvent implements OnEventListener<WalletModelEvent> {
  late WalletModelEvent event;

  SelectWalletModelEvent() {
    RxEventBus.getInstance().oneEventRegisterListener(this);
  }

  @override
  void onEvent(WalletModelEvent e) {
    Logger logger = Logger();
    logger.d(e.model.toJson());
    event = e;
  }

  void eventPost(WalletModel model) async {
    final WalletModelEvent f = WalletModelEvent();
    f
      ..model = model
      ..key = SelectWalletModelEvent;

    RxEventBus.getInstance().postOneEvent(f);
  }

  @override
  Type get key => SelectWalletModelEvent;
}
