import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/evnet_model.dart';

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

class T implements OnEventListener<A> {

  WalletsUseCase  useCase = WalletsUseCase();

  @override
  void onEvent(A e) {
    print(e.model.toJson());
  }
  
  void eventPost() async{
    final A f = A();
    f.model = useCase.getWalletModels().first;
    f.key = T;
    RxEventBus.getInstance().postOneEvent(f);

  }

  T() {
    RxEventBus.getInstance().oneEventRegisterListener(this);
  }

  @override
  Type get key => T;

}
class B implements OnEventListener<A> {

  WalletsUseCase  useCase = WalletsUseCase();

  @override
  void onEvent(A e) {
    print(e.model.toJson());
  }

  void eventPost() async{
    final A f = A();
    f.model = useCase.getWalletModels().first;
    f.key = B;
    RxEventBus.getInstance().postEvent(f);

  }

  B() {
    RxEventBus.getInstance().registerListener(this);
  }

  @override
  Type get key => B;

}



