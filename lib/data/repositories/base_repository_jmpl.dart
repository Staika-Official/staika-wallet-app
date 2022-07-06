import 'dart:collection';

import 'package:staika_app/core/constants/server_url.dart';
import 'package:staika_app/core/network/api_client.dart';
import 'package:staika_app/core/network/rest_client.dart';
import 'package:staika_app/flavors.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/20
/// Time: 5:44 오후
abstract class BaseRepository {

  abstract BaseUrl baseUrl;
  final Map<String,String> queriesMap = {};

  RestClient getAPIClient({bool needToken = true}){
    return  APIClient(needToken: needToken ,baseUrl: baseUrl.value).getApiClient();
  }


}

enum BaseUrl{
  wallet, uaa ,board, member
}

extension UrlExtension on BaseUrl {
  String get value{
    switch(this){
      case BaseUrl.wallet:
        return F.isDev
            ? '${ServerUrl.dev}/services/wallet'
            : '${ServerUrl.prod}/services/wallet';
      case BaseUrl.uaa:
        return F.isDev
            ? '${ServerUrl.dev}/services/uaa'
            : '${ServerUrl.prod}/services/uaa';
      case BaseUrl.board:
        return F.isDev
            ? '${ServerUrl.dev}/services/board'
            : '${ServerUrl.prod}/services/board';
      case BaseUrl.member:
        return F.isDev
            ? '${ServerUrl.dev}/services/member'
            : '${ServerUrl.prod}/services/member';
    }
  }
}