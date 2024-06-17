import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:staika_app/core/firebase/remote_config.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';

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
          title: Text(Lang.current.need_update),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text(Lang.current.need_update_desc),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text(Lang.current.update),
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

String removeSerialNumberString(String nftName) {
  // 정규 표현식 패턴 생성
  RegExp regExp = RegExp(r"(.+)\s+#\d+");

  // 패턴에 맞는 첫 번째 문자열 추출
  Match? match = regExp.firstMatch(nftName);

  if (match != null) {
    return match.group(1)!;
  } else {
    return nftName;
  }
}

String extractSerialNumberString(String nftName) {
  // 정규 표현식 패턴 생성
  RegExp regExp = RegExp(r"#\d+");

  // 패턴에 맞는 첫 번째 문자열 추출
  Match? match = regExp.firstMatch(nftName);

  if (match != null) {
    return match.group(0)!;
  } else {
    return nftName;
  }
}
