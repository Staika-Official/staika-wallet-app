import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';

import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:test/test.dart';

void main() {
  group('이벤트 버스 테스트', () {
    test('연속 테스트 ', () {
      B event = B();
      event.eventPost();
      event.eventPost();
      event.eventPost();
    });
    test('한번받기 테스트 ', () {
      T event = T();
      event.eventPost();
      event.eventPost();
      event.eventPost();
    });
    test('한번 받기 객체2개', () {
      T event1 = T();
      event1.eventPost();
      T event2 = T();
      event2.eventPost();
      event1.eventPost();
      event2.eventPost();
    });
  });
}

class T implements OnEventListener<WalletModelEvent> {
  WalletsUseCase useCase = WalletsUseCase();
  late WalletModelEvent event;

  @override
  void onEvent(WalletModelEvent e) {
    print('mBehaviorSubject = ${e.model.toJson()}\n\n');
    event = e;
  }

  void eventPost() async {
    final WalletModelEvent f = WalletModelEvent();
    // f.model = useCase.getWalletModels().first;
    RxEventBus.getInstance().postOneEvent(f);
  }

  T() {
    RxEventBus.getInstance().oneEventRegisterListener(this);
  }
}

class B implements OnEventListener<WalletModelEvent> {
  late WalletModelEvent event;
  WalletsUseCase useCase = WalletsUseCase();

  @override
  void onEvent(WalletModelEvent e) {
    print('mPublishSubject = ${e.model.toJson()}\n\n');
    event = e;
  }

  void eventPost() async {
    final WalletModelEvent f = WalletModelEvent();
    // f.model = useCase.getWalletModels().first;
    RxEventBus.getInstance().postEvent(f);
  }

  B() {
    RxEventBus.getInstance().registerListener(this);
  }
}
