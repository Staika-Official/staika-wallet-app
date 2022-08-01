import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:staika_app/core/network/api_client.dart';
import 'package:staika_app/core/network/rest_client.dart';
import 'package:test/test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:dio/dio.dart';
import 'a_p_i_client_test.mocks.dart';

@GenerateMocks([RestClient])
void main() {
  test('토큰 테스트', () async {
    var mockRestClient = MockRestClient();
    WidgetsFlutterBinding.ensureInitialized();
    APIClient apiClient = APIClient(restClient: mockRestClient);
    // apiClient.setInterceptors(o);
    var cancelToken = CancelToken();
    //
    // when(mockRestClient.getEventList(cancelToken)).thenThrow(DioError(
    //   response: Response(
    //     statusCode: 401,
    //     statusMessage: 'AccessToken 만료',
    //     requestOptions: RequestOptions(path: ''),
    //   ),
    //   requestOptions: RequestOptions(path: ''),
    // ));
    //
    // try {
    //
    //   await apiClient.getApiClient().getEventList(cancelToken);
    // } catch (e) {
    //   DioError a = e as DioError;
    //   expect(a.response?.statusCode, 401);
    //   try {
    //     expect('ok', await apiClient.onErrorInterceptor(a, ErrorInterceptorHandler(), Dio()));
    //   } catch (e) {
    //     DioError a = e as DioError;
    //     print(a.error.toString());
    //   }
    //
    // }
  });
}
