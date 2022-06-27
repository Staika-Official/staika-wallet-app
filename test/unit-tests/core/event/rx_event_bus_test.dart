import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/evnet_model.dart';

import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:test/test.dart';

void main() {
  test('이벤트 버스 테스트', () async{
    T event = T();
    // RxEventBus.instance?.oneEventRegisterListener(event);
    event.eventPost();
    event.eventPost();
    event.eventPost();
    await Future.delayed(Duration(seconds: 10));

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
  // TODO: implement key
  Type get key => T;



 
}



