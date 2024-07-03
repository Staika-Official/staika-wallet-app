import 'package:staika_app/core/constants/server_url.dart';

enum Flavor {
  dev,
  stage,
  prod,
}

extension FlavorProjectName on Flavor {
  String get projectName {
    switch (this) {
      case Flavor.dev:
        return 'Staika-dev';
      case Flavor.stage:
        return 'Staika-dev';
      case Flavor.prod:
        return 'Staika';
    }
  }
}

extension FlavorServerUrl on Flavor {
  String get serverUrl {
    switch (this) {
      case Flavor.dev:
        return ServerUrl.dev;
      case Flavor.stage:
        return ServerUrl.stage;
      case Flavor.prod:
        return ServerUrl.prod;
    }
  }
}

extension FlavorKakaoSdk on Flavor {
  String get nativeAppKey {
    switch (this) {
      case Flavor.dev:
      case Flavor.stage:
        return 'e8ea291eec9e97b48d48a97ef89d283e';
      case Flavor.prod:
        return 'adf9c242ec0a70633855d3b2c29a56ba';
    }
  }
}

class F {
  static Flavor? appFlavor;

  static bool get isDev {
    return appFlavor != Flavor.prod;
  }

  static String get webWalletUrl {
    switch (appFlavor) {
      case Flavor.dev:
        return 'https://wallet.stage.staika.io';
      case Flavor.stage:
        // return 'http://192.168.88.241:3000';
        // return 'http://192.168.45.174:3000';
        return 'https://wallet.stage.staika.io';
      case Flavor.prod:
        return 'https://wallet.staika.io';
      default:
        return 'https://wallet.stage.staika.io';
    }
  }
}
