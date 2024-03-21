import 'package:solana/solana.dart';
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

  static SolanaClient get solanaClient {
    switch (appFlavor) {
      case Flavor.dev:
        return SolanaClient(
          rpcUrl: Uri.parse('https://api.devnet.solana.com'),
          websocketUrl: Uri.parse('wss://api.devnet.solana.com'),
        );
      case Flavor.stage:
        return SolanaClient(
          rpcUrl: Uri.parse('https://api.devnet.solana.com'),
          websocketUrl: Uri.parse('wss://api.devnet.solana.com'),
        );
      case Flavor.prod:
        return SolanaClient(
          rpcUrl: Uri.parse('https://solana-mainnet.g.alchemy.com/v2/7doIm9toFmc5cZGDeN0pPzNmuVx4Od3e'),
          websocketUrl: Uri.parse('wss://solana-mainnet.g.alchemy.com/v2/7doIm9toFmc5cZGDeN0pPzNmuVx4Od3e'),
        );
      default:
        return SolanaClient(
          rpcUrl: Uri.parse('https://api.devnet.solana.com'),
          websocketUrl: Uri.parse('wss://api.devnet.solana.com'),
        );
    }
  }
}
