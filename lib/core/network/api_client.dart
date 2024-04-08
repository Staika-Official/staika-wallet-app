import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/src/foundation/assertions.dart';
import 'package:get/get.dart' as getx;
import 'package:logger/logger.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/response_status.dart';
import 'package:staika_app/core/firebase/crashlytics.dart';
import 'package:staika_app/core/network/rest_client.dart';
import 'package:staika_app/data/repositories/base_repository_impl.dart';
import 'package:staika_app/data/repositories/shared_pref.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:get/get.dart' as getx;
/*
RestClient 객체 생성 클래스
* */
class APIClient {
  final bool needToken;
  final String? baseUrl;
  RestClient? restClient;
  final Dio _dio = Dio();

  APIClient({this.needToken = true, this.baseUrl, this.restClient}) {
    restClient ??= baseUrl == null ? RestClient(_dio) : RestClient(_dio, baseUrl: baseUrl!);
  }

  RestClient getApiClient() {
    _dio.interceptors.clear();
    _dio.interceptors.add(InterceptorsWrapper(
      onResponse: (e, handler) => response(e, handler),
      onRequest: (options, handler) => requestInterceptor(options, handler, needToken),
      onError: (error, handler) => onErrorInterceptor(error, handler, _dio),
    ));
    return restClient!;
  }

  response(Response e, ResponseInterceptorHandler handler) {
    // var logger = Logger();
    // logger.d(e.data);
    if (e.data is List<dynamic>) {
      List<dynamic> tempList = [];
      for (var element in (e.data as List<dynamic>)) {
        final Map<String, dynamic> temp = Map.of(element as Map<String, dynamic>);
        temp['statusCode'] = e.statusCode;
        tempList.add(temp);
      }
      e.data = tempList;
    }

    if (e.data is Map<String, dynamic>) {
      final Map<String, dynamic> temp = Map.of(e.data as Map<String, dynamic>);
      temp['statusCode'] = e.statusCode;
      e.data = temp;
    }
    handler.next(e);
  }

  requestInterceptor(RequestOptions options, RequestInterceptorHandler handler, bool needToken) async {
    var logger = Logger();
    String headerLang = getx.Get.locale!.languageCode == 'ko' ? 'ko-KR' : 'en-US';
    options.headers.addAll({"Accept-Language": headerLang});
    final StringBuffer buffer = StringBuffer();
    buffer.write("--> ${options.method.toUpperCase()}");
    buffer.write(" ${options.baseUrl}${options.path}");

    if (needToken) {
      final accessToken = await SharedPref.getInstance().loadData(PrefKey.accessToken);
      options.headers['Authorization'] = 'Bearer $accessToken';
      buffer.write("\n headers -> ${options.headers}");
    }
    buffer.write("\n queryParameters -> ${options.queryParameters}");
    buffer.write("\n params -> ${options.data}");
    logger.d(buffer.toString());
    handler.next(options);
  }

  onErrorInterceptor(DioException error, ErrorInterceptorHandler handler, Dio dio) async {
    var logger = Logger();

    logger.d("--> ${error.response?.statusCode} ${"${error.response?.statusMessage}"}");

    String errorMessage = error.response?.statusMessage ?? 'error';

    FirebaseCrashlytics.instance.recordError(
      error,
      error.stackTrace,
      reason: 'api error : ${error.response?.statusCode}, ${errorMessage}, ${error.requestOptions.path}, ${getx.Get.currentRoute}',

    );
    switch (error.response?.statusCode) {
      // AccessToken 만료
      case ResponseStatus.unauthorized:
        final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
        final refreshToken = await localSaveUseCase.loadRefreshToken();
        final deviceId = await localSaveUseCase.loadUuid();
        final PackageInfo info = await PackageInfo.fromPlatform();

        var refreshDio = Dio();

        /// 토큰 갱신 API 요청 시 AccessToken(만료), RefreshToken 포함
        refreshDio.options.headers['Authorization'] = 'Bearer $refreshToken';

        AndroidDeviceInfo? androidDeviceInfo;
        IosDeviceInfo? iosDeviceInfo;

        Future<void> getDeviceInfo() async {
          final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

          if (Platform.isAndroid) {
            androidDeviceInfo = await deviceInfo.androidInfo;
          } else {
            iosDeviceInfo = await deviceInfo.iosInfo;
          }
        }

        await getDeviceInfo();

        /// 토큰 갱신 API 요청
        final StringBuffer buffer = StringBuffer();
        refreshDio.post('${BaseUrl.uaa.value}/api/sign-in/token', data: {
          'clientId': 'WALLET',
          'deviceId': deviceId,
          'platform': Platform.isAndroid ? 'Android' : 'iOS',
          "deviceModel": Platform.isAndroid ? androidDeviceInfo!.model : iosDeviceInfo!.utsname.machine,
          "osVersion": Platform.isAndroid ? androidDeviceInfo!.version.sdkInt.toString() : iosDeviceInfo!.systemVersion,
          'appVersion': info.version,
        }).then((value) async {
          final Map<String, dynamic> map = value.data;
          final newAccessToken = map['accessToken'];
          final newRefreshToken = map['refreshToken'];
          await localSaveUseCase.saveAccessToken(accessToken: newAccessToken);
          await localSaveUseCase.saveRefreshToken(refreshToken: newRefreshToken);

          /// AccessToken의 만료로 수행하지 못했던 API 요청에 담겼던 AccessToken 갱신
          error.requestOptions.headers['Authorization'] = 'Bearer $newAccessToken';

          /// 수행하지 못했던 API 요청 복사본 생성
          dio
              .request(error.requestOptions.baseUrl + error.requestOptions.path,
                  options: Options(method: error.requestOptions.method, headers: error.requestOptions.headers), data: error.requestOptions.data, queryParameters: error.requestOptions.queryParameters)
              .then((value) {
            return handler.resolve(value);
          }, onError: (error) {
            logger.log(Level.error, error.toString());
            if (error is DioException) {
              final res = (error).response;
              buffer.clear();
              buffer.write('원래 api 재요청 실패');
              buffer.write('\n${res!.statusMessage}');
              logger.log(Level.error, buffer.toString());
              handler.next(error);
            }
          });

          ///요청 로그
          buffer.clear();
          buffer.write("dio 수행하지 못했던 API 요청 복사본 요청");
          buffer.write("\n--> ${error.requestOptions.method.toUpperCase()}");
          buffer.write('\n${error.requestOptions.baseUrl}${error.requestOptions.path}');
          buffer.write("\n headers -> ${error.requestOptions.headers}");
          buffer.write("\n queryParameters -> ${error.requestOptions.queryParameters}");
          buffer.write("\n params -> ${error.requestOptions.data}");
          logger.log(Level.error, buffer.toString());

          ///API 복사본으로 재요청
        }, onError: (error) {
          logger.log(Level.error, error.toString());
          if (error is DioException) {
            final res = (error).response;
            buffer.clear();
            buffer.write('리플레쉬 토큰 갱신 에러');
            buffer.write('\n${res!.statusMessage}');
            logger.log(Level.error, buffer.toString());
          }
          error.response?.statusCode = ResponseStatus.reLogin;
          error.response?.statusMessage = "reLogin";
          handler.next(error);
        });

        ///refreshToken 토큰 로그
        buffer.clear();
        buffer.write("dio refreshToken 요청");
        buffer.write("\n--> ${refreshDio.options.method.toUpperCase()}");
        buffer.write('\n${BaseUrl.uaa.value}/api/sign-in/token');
        buffer.write("\n headers -> ${refreshDio.options.headers}");
        buffer.write("\n queryParameters -> ${refreshDio.options.queryParameters}");
        buffer.write("\n params -> ${refreshDio.options.extra}");
        logger.log(Level.error, buffer.toString());
        return 'ok';
      default:
        return handler.next(error);
    }
  }
}
