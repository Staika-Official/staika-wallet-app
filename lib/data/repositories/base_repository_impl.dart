import 'package:staika_app/core/network/api_client.dart';
import 'package:staika_app/core/network/rest_client.dart';
import 'package:staika_app/flavors.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/20
/// Time: 5:44 오후
abstract class BaseRepository {
  abstract BaseUrl baseUrl;
  final Map<String, dynamic> queriesMap = {};

  RestClient getAPIClient({bool needToken = true}) {
    return APIClient(needToken: needToken, baseUrl: baseUrl.value).getApiClient();
  }
}

enum BaseUrl { wallet, uaa, board, member, walletGo }

extension UrlExtension on BaseUrl {
  String get value {
    switch (this) {
      case BaseUrl.wallet:
        return '${F.appFlavor!.serverUrl}/services/wallet';
      case BaseUrl.uaa:
        return '${F.appFlavor!.serverUrl}/services/uaa';
      case BaseUrl.board:
        return '${F.appFlavor!.serverUrl}/services/board';
      case BaseUrl.member:
        return '${F.appFlavor!.serverUrl}/services/member';
      case BaseUrl.walletGo:
        return '${F.appFlavor!.serverUrl}/services/wallet-go';
    }
  }
}
