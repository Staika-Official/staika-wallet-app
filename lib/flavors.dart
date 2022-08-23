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

extension FlavorKakaoSdk on Flavor {
  String get nativeAppKey {
    switch (this) {
      case Flavor.DEV:
      case Flavor.STAGE:
        return 'e8ea291eec9e97b48d48a97ef89d283e';
      case Flavor.PROD:
        return 'adf9c242ec0a70633855d3b2c29a56ba';
    }
  }
}

class F {
  static Flavor? appFlavor;
}
