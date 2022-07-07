enum Flavor {
  DEV,
  PROD,
}

class F {
  static Flavor? appFlavor;

  static String get name => appFlavor?.name ?? '';

  static bool get isDev => appFlavor?.name == 'DEV';

  static String get projectName => appFlavor?.name == 'DEV' ? 'Staika-dev' : 'Staika';
}
