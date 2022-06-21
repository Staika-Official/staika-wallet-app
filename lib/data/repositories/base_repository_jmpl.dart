import 'package:staika_app/core/network/api_client.dart';
import 'package:staika_app/core/network/rest_client.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/20
/// Time: 5:44 오후
abstract class BaseRepositoryImpl {

  abstract BaseUrl baseUrl;

  RestClient getAPIClient({bool needToken = false}){
    return  APIClient(needToken: needToken ,baseUrl: baseUrl.value).getApiClient();
  }
}

enum BaseUrl{
  photos ,wallet
}

extension UrlExtension on BaseUrl {
  String get value{
    switch(this){

      case BaseUrl.photos:
        return 'https://picsum.photos/';

      case BaseUrl.wallet:
        return 'https://picsum.photos/';
    }
  }
}