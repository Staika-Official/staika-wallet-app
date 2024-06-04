import 'dart:async';
import 'dart:collection';

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:logger/logger.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/response_status.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/services.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/13
/// Time: 11:25 오전
/// https://mings.in/retrofit.dart/ 참고
class NetworkDataHelper {
  final Logger _logger = Logger();
  final Rx<NetWorkState> _networkState = NetWorkState.idle.obs;
  final List<NetWorkState> _tempProgressList = [];
  final Map<String, CancelToken> _cancelToken = HashMap();

  _setState(NetWorkState state) {
    switch (state) {
      case NetWorkState.idle:
        _networkState.value = state;
        break;
      case NetWorkState.loading:
        _tempProgressList.add(state);
        _networkState.value = state;
        break;
      case NetWorkState.completion:
      case NetWorkState.error:
        final int index = _tempProgressList.indexOf(NetWorkState.loading);
        if (index != -1) _tempProgressList.removeAt(index);
        if (_tempProgressList.isEmpty) {
          _networkState.value = state;
        }
        break;
    }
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

  execute<T>(
    Future<T> Function(CancelToken ct) item,
    Function(T) data, {
    bool isOverLapCheck = true,
    bool isShowProgress = true,
    Function(Map err)? errorCallback,
  }) {
    _baseExecute(
      item,
      data: data,
      errorCallback: errorCallback,
      isShowProgress: isShowProgress,
      isOverLapCheck: isOverLapCheck,
    );
  }

  /// ex) helper.syncExecute2<List<AccountInfoEntity>,List<PriceInfoEntity>,List<WalletModel>>((cancelToken) => _getInfo(), (cancelToken, item) {
  ///       StringBuffer sb = StringBuffer();
  ///       for (var element in item) {
  ///         if (element.tokenInfo.publicKey.isNotEmpty) {
  ///           sb.write('${element.tokenInfo.publicKey},');
  ///         }
  ///       }
  ///       return _getPriceInfo(sb.toString());
  ///     } , (item ,item2) {
  ///       log(item.toString());
  ///       log(item2.toString());
  ///     }
  ///     );
  syncExecute2<A, B>(
    Future<A> Function(CancelToken ct) item,
    Future<B> Function(CancelToken ct, A a) item2,
    Function(A a, B b) data2, {
    bool isOverLapCheck = true,
    bool isShowProgress = true,
    Function(Map err)? errorCallback,
  }) async {
    ///중복 호출 방지용
    _baseExecute(item, item2: item2, data2: data2, errorCallback: errorCallback, isShowProgress: isOverLapCheck, isOverLapCheck: isOverLapCheck);
  }

  syncExecute3<A, B, C>(
    Future<A> Function(CancelToken ct) item,
    Future<B> Function(CancelToken ct, A a) item2,
    Future<C> Function(CancelToken ct, A a, B b) item3,
    Function(A a, B b, C c) data3, {
    bool isOverLapCheck = true,
    bool isShowProgress = true,
    Function(Map error)? errorCallback,
  }) {
    _baseExecute(item, item2: item2, item3: item3, data3: data3, errorCallback: errorCallback, isShowProgress: isOverLapCheck, isOverLapCheck: isOverLapCheck);
  }

  syncExecute4<A, B, C, D>(
    Future<A> Function(CancelToken ct) item,
    Future<B> Function(CancelToken ct, A a) item2,
    Future<C> Function(CancelToken ct, A a, B b) item3,
    Future<D> Function(CancelToken ct, A a, B b, C c) item4,
    Function(A a, B b, C c, D d) data4, {
    bool isOverLapCheck = true,
    bool isShowProgress = true,
    Function(Map error)? errorCallback,
  }) {
    _baseExecute(item, item2: item2, item3: item3, item4: item4, data4: data4, errorCallback: errorCallback, isShowProgress: isOverLapCheck, isOverLapCheck: isOverLapCheck);
  }

  /// ex)  helper.multiExecute((cancelToken) {
  ///     List<Future<dynamic>> temp = [];
  ///     temp.add(_getInfo());
  ///     temp.add(_getInfo());
  ///     return temp;
  ///     },(p0) async{
  ///     log(p0.toString());
  ///     },);
  multiExecute(List<Future<dynamic>> Function(CancelToken ct) item, Function(List<dynamic>) data,
      {bool isOverLapCheck = true, bool isShowProgress = true, Function(Map errorResponse)? errorCallback}) async {
    ///중복 호출 방지용
    if (isOverLapCheck) {
      if (_hasCancelTokenRegister(item.runtimeType.toString())) {
        return;
      }
    }
    if (isShowProgress) {
      _setState(NetWorkState.idle);
      _setState(NetWorkState.loading);
    }
    var cancelToken = CancelToken();

    ///캔슬이 필요할경우 관리 등록
    if (item.runtimeType.toString().contains('CancelToken')) {
      _cancelToken[item.runtimeType.toString()] = cancelToken;
    }
    await Future.wait(item(cancelToken)).then((value) {
      _logger.log(Level.debug, value.toString());
      if (isShowProgress) {
        _setState(NetWorkState.completion);
      }
      data(value);
    }).catchError((Object obj) {
      _logger.log(Level.error, obj.toString());
      if (isShowProgress) {
        _setState(NetWorkState.error);
      }
      _removeCancelToken(item.runtimeType.toString());
      _errorHandler(_logger, obj, errorCallback: errorCallback);
    });
  }

  _baseExecute<A, B, C, D>(Future<A> Function(CancelToken ct) item,
      {Function(A)? data,
      bool isOverLapCheck = true,
      Future<B> Function(CancelToken ct, A a)? item2,
      Function(A a, B b)? data2,
      Future<C> Function(CancelToken ct, A a, B b)? item3,
      Function(A a, B b, C c)? data3,
      Future<D> Function(CancelToken ct, A a, B b, C c)? item4,
      Function(A a, B b, C c, D d)? data4,
      bool isShowProgress = true,
      Function(Map err)? errorCallback}) async {
    ///중복 호출 방지용
    if (isOverLapCheck) {
      if (_hasCancelTokenRegister(item.runtimeType.toString())) {
        return;
      }
    }
    if (isShowProgress) {
      _setState(NetWorkState.idle);
      _setState(NetWorkState.loading);
    }
    try {
      var cancelToken = _cancelTokenRegister(item.runtimeType.toString());
      var tempItem = await item(cancelToken);
      _logger.log(Level.debug, tempItem);

      _removeCancelToken(item.runtimeType.toString());
      if (item2 == null) {
        if (isShowProgress) {
          _setState(NetWorkState.completion);
        }
        if (data != null) {
          data(tempItem);
        }
        return;
      }

      cancelToken = _cancelTokenRegister(item2.runtimeType.toString());
      var temp2Item = await item2(cancelToken, tempItem);
      _logger.log(Level.debug, temp2Item);
      _removeCancelToken(item2.runtimeType.toString());
      if (item3 == null) {
        if (isShowProgress) {
          _setState(NetWorkState.completion);
        }
        if (data2 != null) {
          data2(tempItem, temp2Item);
        }
        return;
      }

      cancelToken = _cancelTokenRegister(item3.runtimeType.toString());
      var temp3Item = await item3(cancelToken, tempItem, temp2Item);
      _logger.log(Level.debug, temp3Item);
      _removeCancelToken(item3.runtimeType.toString());
      if (item4 == null) {
        if (isShowProgress) {
          _setState(NetWorkState.completion);
        }
        if (data3 != null) {
          data3(tempItem, temp2Item, temp3Item);
        }
        return;
      }

      cancelToken = _cancelTokenRegister(item4.runtimeType.toString());
      var temp4Item = await item4(cancelToken, tempItem, temp2Item, temp3Item);
      _logger.log(Level.debug, temp3Item);
      _removeCancelToken(item4.runtimeType.toString());
      data4!(tempItem, temp2Item, temp3Item, temp4Item);
      if (isShowProgress) {
        _setState(NetWorkState.completion);
      }
      _setState(NetWorkState.completion);
    } catch (error, stacktrace) {
      _logger.log(Level.error, error.toString(), error: error, stackTrace: stacktrace);
      if (isShowProgress) {
        _setState(NetWorkState.error);
      }
      _removeCancelToken(item.runtimeType.toString());
      _errorHandler(_logger, error, errorCallback: errorCallback);
    }
  }

  bool _hasCancelTokenRegister(String key) {
    return _cancelToken.containsKey(key);
  }

  CancelToken _cancelTokenRegister(String key) {
    var cancelToken = CancelToken();
    _cancelToken[key] = cancelToken;
    return cancelToken;
  }

  _errorHandler(Logger logger, Object error, {Function(Map errorResponse)? errorCallback}) async {
    switch (error.runtimeType) {
      case DioException:
        final res = (error as DioException).response;
        _logger.log(Level.error, 'Got error : ${res?.statusCode} -> ${res?.statusMessage}');
        if (res?.statusCode == ResponseStatus.reLogin && res?.statusMessage == 'reLogin') {
          final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
          localSaveUseCase.removeAllData();
          if (await GoogleSignIn().isSignedIn()) {
            GoogleSignIn().signOut();
          }
          AuthService.to.signInStep.value = SignInStep.init;
          Get.offAllNamed(Routes.init);
          return;
        }
        if (errorCallback != null) {
          if (res?.data is Map<String, dynamic>) {
            errorCallback(res!.data ?? {'errorMessage': 'Unknown Error'});
          } else {
            errorCallback({'errorMessage': 'Unknown Error'});
          }
        }
        break;
      default:
        if (errorCallback != null) errorCallback(error as Map);
        break;
    }
  }
}

mixin NetworkState {
  final NetworkDataHelper _helper = NetworkDataHelper();

  Rx<NetWorkState> getNetWorkState() {
    return _helper._networkState;
  }

  NetworkDataHelper getNetworkDataHelper() {
    return _helper;
  }
}
