import 'package:localizely_sdk/localizely_sdk.dart';
import 'package:package_info_plus/package_info_plus.dart';

void initLocalizely() async {
  PackageInfo packageInfo = await PackageInfo.fromPlatform();

  Localizely.init('155210cb38b445f9b149d8dbe3a2b824442fa125', '553836aeb9004e1fa7293d64f5ac6feb'); // Init sdk
  Localizely.setPreRelease(true); // Add this only if you want to use prereleases
  Localizely.setAppVersion(packageInfo.version); // Add this only if you want to explicitly set the application version, or in cases when automatic detection is not possible (e.g. Flutter web apps)
}
