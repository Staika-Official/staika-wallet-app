import 'package:flutter/material.dart';
import 'package:staika_app/core/firebase/remote_config.dart';
import 'package:package_info_plus/package_info_plus.dart';

Future<void> showForceUpdateDialog(BuildContext context) async {
  dynamic remoteAppVersion = getConfig(dataType: ConfigType.string, configKey: 'minimum_app_version');
  PackageInfo packageInfo = await PackageInfo.fromPlatform();

  List<int> splitVersionString(String versionString) {
    return versionString.split('.').map((element) => int.parse(element)).toList();
  }

  List<int> minAppVersion = splitVersionString(remoteAppVersion);
  List<int> deviceAppVersion = splitVersionString(packageInfo.version);

  isUpgradeTarget() {
    bool isUnderMinVersion = false;

    for (int i = 0; i < minAppVersion.length; i++) {
      if (minAppVersion[i] > deviceAppVersion[i]) {
        isUnderMinVersion = true;
        break;
      } else if (minAppVersion[i] < deviceAppVersion[i]) {
        break;
      }
    }
    return isUnderMinVersion;
  }

  if (isUpgradeTarget()) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('업데이트가 필요합니다.'),
          content: SingleChildScrollView(
            child: ListBody(
              children: const <Widget>[
                Text('앱을 원활하게 사용하기 위해서\n업데이트가 필요합니다.'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('업데이트하기'),
              onPressed: () {
                //TODO. 앱스토어로 이동하는 로직으로 대체 필요
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}

bool isFakeEmail(String email) => email.contains('@privaterelay.appleid.com');