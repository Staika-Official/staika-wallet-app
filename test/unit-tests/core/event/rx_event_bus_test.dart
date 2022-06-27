import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';

import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:test/test.dart';

void main() {
  group('이벤트 버스 테스트', () {
    test('연속 테스트 ', () async{
      B event = B();
      event.eventPost();
      event.eventPost();
      event.eventPost();


    });
    test('한번받기 테스트 ', () async{
      T event = T();
      event.eventPost();
      event.eventPost();
      event.eventPost();
    });
  });

}

class T implements OnEventListener<WalletModelEvent> {

  WalletsUseCase  useCase = WalletsUseCase();
late WalletModelEvent event;
  @override
  void onEvent(WalletModelEvent e) {
    print(e.model.toJson());
    event = e;
  }
  
  void eventPost() async{
    final WalletModelEvent f = WalletModelEvent();
    f.model = useCase.getWalletModels().first;
    // f.key = T;
    RxEventBus.getInstance().postOneEvent(f);

  }

  T() {
    RxEventBus.getInstance().oneEventRegisterListener(this);
  }




}
class B implements OnEventListener<WalletModelEvent> {
  late WalletModelEvent event;
  WalletsUseCase  useCase = WalletsUseCase();

  @override
  void onEvent(WalletModelEvent e) {
    print(e.model.toJson());
    event = e;
  }

  void eventPost() async{
    final WalletModelEvent f = WalletModelEvent();
    f.model = useCase.getWalletModels().first;
    // f.key = B;
    RxEventBus.getInstance().postEvent(f);

  }

  B() {
    RxEventBus.getInstance().registerListener(this);
  }




}



