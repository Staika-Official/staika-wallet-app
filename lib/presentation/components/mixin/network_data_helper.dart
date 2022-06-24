import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/13
/// Time: 11:25 오전
/// https://mings.in/retrofit.dart/ 참고
class NetworkDataHelper {

  final Logger _logger = Logger();

  final Rx<NetWorkState> networkState = NetWorkState.Idle.obs;


  _setState(NetWorkState state) {
    networkState.value = state;
  }

  execute<T>(Future<T> item, Function(T) data,
      {Function(String)? error}) {
    _setState(NetWorkState.Idle);
    _setState(NetWorkState.Loading);

    _logger.d('State.Loading');
    item.then((value) {
      _logger.d(value);
      data(value);
      _setState(NetWorkState.Completion);

    }).catchError((Object obj) {
      _setState(NetWorkState.Error);

      switch (obj.runtimeType) {
        case DioError:
          final res = (obj as DioError).response;
          _logger.e("Got error : ${res?.statusCode} -> ${res?.statusMessage}");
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
mixin NetworkState {
  final Rx<NetWorkState> networkState = Rx(NetWorkState.Idle);
  final NetworkDataHelper helper = NetworkDataHelper();

  Rx<NetWorkState> getNetWorkState(){
    return helper.networkState;
  }
  NetworkDataHelper getNetworkDataHelper(){
    return helper;
  }

}

enum NetWorkState { Idle, Loading, Completion, Error }
