import 'package:logger/logger.dart';
import 'package:dio/dio.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/13
/// Time: 11:25 오전
/// https://mings.in/retrofit.dart/ 참고
class NetworkDataHelper {
  State _networkState = State.Idle;
  Logger logger = Logger();


  setState(State state) {
    _networkState = state;
  }

  execute<T>(Future<T> item, Function(T) data,
      {Function(String)? error}) {
    setState(State.Idle);
    setState(State.Loading);

    logger.d('State.Loading');
    item.then((value) {
      logger.d(value);
      data(value);
      setState(State.Completion);

    }).catchError((Object obj) {
      setState(State.Error);

      switch (obj.runtimeType) {
        case DioError:
          final res = (obj as DioError).response;
          logger.e("Got error : ${res?.statusCode} -> ${res?.statusMessage}");
          if (error != null) {
            error(res?.statusMessage ?? '');
          }
          break;
        default:
          break;
      }
    });

  }
}

enum State { Idle, Loading, Completion, Error }
