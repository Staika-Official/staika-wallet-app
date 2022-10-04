import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/services.dart';
import 'package:url_launcher/url_launcher.dart';

class AppUpdate extends StatefulWidget {
  const AppUpdate({Key? key}) : super(key: key);

  @override
  State<AppUpdate> createState() => _AppUpdateState();
}

class _AppUpdateState extends State<AppUpdate> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return WillPopScope(
            onWillPop: () async => false,
            child: AlertDialog(
              title: const Text('업데이트 알림'),
              content: SingleChildScrollView(
                child: ListBody(
                  children: <Widget>[
                    Text(AuthService.to.isForceUpdate ? '최신 버전이 출시되었습니다.\n업데이트 후 이용해 주시기 바랍니다.'
                      : '최신 버전이 출시되었습니다.\n지금 업데이트 하시겠습니까?'),
                  ],
                ),
              ),
              actions: <Widget>[
                Visibility(
                  visible: !AuthService.to.isForceUpdate && AuthService.to.hasUpdate,
                  child: TextButton(
                    onPressed: () {
                      AuthService.to.postponeUpdate();
                      Get.offAllNamed(Routes.login);
                    },
                    child: const Text('나중에'),
                  ),
                ),
                Visibility(
                  visible: AuthService.to.isForceUpdate,
                  child: TextButton(
                    onPressed: () => exit(0),
                    child: const Text('종료'),
                  ),
                ),
                TextButton(
                  child: const Text('업데이트'),
                  onPressed: () async{
                    if (Platform.isAndroid || Platform.isIOS) {
                      final url = Uri.parse(
                        Platform.isAndroid
                            ? "market://details?id=kr.co.eztechfin.staika_app"
                            : "https://apps.apple.com/app/id1629354285",
                      );
                      launchUrl(
                        url,
                        mode: LaunchMode.externalApplication,
                      );
                    }
                  },
                ),
              ],
            ),
          );
        },
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          color: Color(0xffF97330),
          image: DecorationImage(
            fit: BoxFit.fitWidth,
            image: AssetImage(
              'assets/images/login_background_image.png',
            ),
          ),
        ),
      ),
    );
  }
}
