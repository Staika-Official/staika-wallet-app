import 'dart:async';
import 'dart:collection';
import 'package:rxdart/rxdart.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/27
/// Time: 1:32 오후
class RxEventBus {
  final BehaviorSubject<dynamic> mBehaviorSubject = BehaviorSubject(sync: true);
  final PublishSubject<dynamic> mPublishSubject = PublishSubject(sync: true);
  static RxEventBus? _instance;
  final Map<String, StreamSubscription> _map = HashMap();

  RxEventBus._();

  static RxEventBus getInstance() {
    return _instance ??= RxEventBus._();
  }

  void registerListener<E extends BaseEvents>(OnEventListener<E> listener) {
    StreamSubscription listen =
        mPublishSubject.where((event) => event.key == listener.key).listen((event) {
      listener.onEvent(event);
    });
    _map[listener.key.toString()] = listen;
  }

  void oneEventRegisterListener<E extends BaseEvents>(OnEventListener<E> listener) {
    if (_map.containsKey(listener.key.toString())) {
      _map[listener.key.toString()]?.cancel();
      _map.remove(listener.key.toString());
    }

    StreamSubscription listen =
        mBehaviorSubject.where((event) => event.key == listener.key).listen((event) {
      listener.onEvent(event);
      _unregisterListener(listener.key);
    });

    _map[listener.key.toString()] = listen;
  }

  void _unregisterListener(Type key) {
    _map[key.toString()]?.cancel();
    if (_map.containsKey(key.toString())) {
      _map.remove(key.toString());
    }
  }

  void postEvent(BaseEvents event) {
    mPublishSubject.add(event);
  }

  void postOneEvent(BaseEvents event) {
    mBehaviorSubject.add(event);
  }
}

abstract class OnEventListener<E extends BaseEvents> {
  final Type key;
  OnEventListener(this.key);
  void onEvent(E e);

}

abstract class BaseEvents {
  late Type key;


}
