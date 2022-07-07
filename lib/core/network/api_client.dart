import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/network/rest_client.dart';
import 'package:staika_app/data/repositories/shared_pref.dart';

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
      // onResponse: (e, handler) => response(e, handler),
      onRequest: (options, handler) => requestInterceptor(options, handler, needToken),
      onError: (error, handler) => onErrorInterceptor(error, handler, _dio),
    ));
    return restClient!;
  }

  response(Response e, ResponseInterceptorHandler handler) {
    var logger = Logger();
    logger.d(e.data);
  }

  requestInterceptor(
      RequestOptions options, RequestInterceptorHandler handler, bool needToken) async {
    var logger = Logger();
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

  onErrorInterceptor(DioError error, ErrorInterceptorHandler handler, Dio dio) async {
    var logger = Logger();

    logger.d("--> ${error.response?.statusCode} ${"${error.response?.statusMessage} }"}");
    //FixMe :  AccessToken 만료 코드 처리
    switch (error.response?.statusCode) {
      // AccessToken 만료
      case 401:
        //FixMe :  AccessToken /refreshToken 로드

        // final accessToken = '';
        // final refreshToken = '';
        //
        // var refreshDio = Dio();
        // // 토큰 갱신 API 요청 시 AccessToken(만료), RefreshToken 포함
        // refreshDio.options.headers['Authorization'] = 'Bearer $accessToken';
        // refreshDio.options.headers['Refresh'] = 'Bearer $refreshToken';
        //
        // // 토큰 갱신 API 요청
        // final refreshResponse = await refreshDio.get('/token/refresh');
        //
        // // response로부터 새로 갱신된 AccessToken과 RefreshToken 파싱
        // final newAccessToken = refreshResponse.headers['Authorization']![0];
        // final newRefreshToken = refreshResponse.headers['Refresh']![0];
        //
        // //FixMe :  기기에 저장된 AccessToken 과 RefreshToken 갱신
        // // await storage.write(key: 'ACCESS_TOKEN', value: newAccessToken);
        // // await storage.write(key: 'REFRESH_TOK/EN', value: newRefreshToken);
        //
        // // AccessToken의 만료로 수행하지 못했던 API 요청에 담겼던 AccessToken 갱신
        // error.requestOptions.headers['Authorization'] =
        //     'Bearer $newAccessToken';
        //
        // // 수행하지 못했던 API 요청 복사본 생성
        // final clonedRequest = await dio.request(error.requestOptions.path,
        //     options: Options(
        //         method: error.requestOptions.method,
        //         headers: error.requestOptions.headers),
        //     data: error.requestOptions.data,
        //     queryParameters: error.requestOptions.queryParameters);

        // API 복사본으로 재요청
        // return handler.resolve(clonedRequest);
        return 'ok';

      default:
        return handler.next(error);
    }
  }
}
