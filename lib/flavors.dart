import 'package:staika_app/core/constants/server_url.dart';

enum Flavor {
  DEV,
  STAGE,
  PROD,
}
extension FlavorProjectName on Flavor {
  String get projectName {
    switch (this) {
      case Flavor.DEV:
        return 'Staika-dev';
      case Flavor.STAGE:
        return 'Staika-dev';
      case Flavor.PROD:
        return 'Staika';
    }
  }
}

extension FlavorServerUrl on Flavor {
  String get serverUrl {
    switch (this) {
      case Flavor.DEV:
        return ServerUrl.dev;
      case Flavor.STAGE:
        return ServerUrl.stage;
      case Flavor.PROD:
        return ServerUrl.prod;
    }
  }
}
class F {
  static Flavor? appFlavor;

}
