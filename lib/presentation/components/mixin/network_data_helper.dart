import 'dart:collection';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/13
/// Time: 11:25 오전
/// https://mings.in/retrofit.dart/ 참고
class NetworkDataHelper {
  final Logger _logger = Logger();
  final Rx<NetWorkState> networkState = NetWorkState.Idle.obs;
  final Map<String, CancelToken> _cancelToken = HashMap();

  _setState(NetWorkState state) {
    networkState.value = state;
  }

  cancelAll() {
    for (var element in _cancelToken.keys) {
      _cancelToken[element]!.cancel('cancel');
    }
  }

  _removeCancelToken(String key) {
    Future.delayed(
      const Duration(seconds: 1),
      () {
        _cancelToken.remove(key);
      },
    );
  }

  //

  execute<T>(Future<T> Function(CancelToken cancelToken) item, Function(T) data,
      {Function(String)? error}) {
    _setState(NetWorkState.Idle);
    _setState(NetWorkState.Loading);

    ///중복 호출 방지용
    if (_cancelToken.containsKey(item.runtimeType.toString())) {
      return;
    }

    var cancelToken = CancelToken();
    ///캔슬이 필요할경우 관리 등록
    if (item.runtimeType.toString().contains('CancelToken')) {
      _cancelToken[item.runtimeType.toString()] = cancelToken;
    }
    item(cancelToken).then((value) {
      _logger.log(Level.debug, value);
      data(value);
      _setState(NetWorkState.Completion);
      _removeCancelToken(item.runtimeType.toString());
    }).catchError((Object obj) {
      _logger.log(Level.error, obj.toString());
      _setState(NetWorkState.Error);
      _removeCancelToken(item.runtimeType.toString());
      switch (obj.runtimeType) {
        case DioError:
          final res = (obj as DioError).response;
          _logger.log(Level.error, 'Got error : ${res?.statusCode} -> ${res?.statusMessage}');
          if (res?.statusCode == 600 && res?.statusMessage == 'reLogin') {
            final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
              localSaveUseCase.allRemoveData();
              Get.offAllNamed(Routes.init);
              return;
          }
          if (error != null) {
            error(res?.data['errorMessage'] ??= res.statusMessage ?? 'UnknownError');
          }
          break;
        default:
          break;
      }
    });
  }
}

mixin NetworkState {
  final NetworkDataHelper helper = NetworkDataHelper();

  Rx<NetWorkState> getNetWorkState() {
    return helper.networkState;
  }

  NetworkDataHelper getNetworkDataHelper() {
    return helper;
  }
}

enum NetWorkState { Idle, Loading, Completion, Error }
