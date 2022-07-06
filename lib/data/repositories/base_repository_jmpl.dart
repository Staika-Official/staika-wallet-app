import 'dart:collection';

import 'package:dio/dio.dart';
import 'package:staika_app/core/network/api_client.dart';
import 'package:staika_app/core/network/rest_client.dart';
import 'package:staika_app/flavors.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/20
/// Time: 5:44 오후
abstract class BaseRepository {

  abstract BaseUrl baseUrl;
  // Type getType();
  final Map<String ,CancelToken> cancelMap = HashMap();

  RestClient getAPIClient({bool needToken = true}){
    return  APIClient(needToken: needToken ,baseUrl: baseUrl.value).getApiClient();
  }
  BaseRepository(){

  }
  _cancelRegister(){
    // cancelMap[getType().runtimeType.toString()] =
  }
  cancelExecute(String key){

  }

}

enum BaseUrl{
  photos ,wallet, uaa
}

extension UrlExtension on BaseUrl {
  String get value{
    switch(this){
      case BaseUrl.photos:
        return F.isDev
            ? 'https://picsum.photos/'
            : 'https://picsum.photos/';
      case BaseUrl.wallet:
        return F.isDev
            ? 'https://picsum.photos/'
            : 'https://picsum.photos/';
      case BaseUrl.uaa:
        return F.isDev
            ? 'http://api.dev.staika.io:8080/services/uaa/api'
            : 'http://api.dev.staika.io:8080/services/uaa/api';
    }
  }
}