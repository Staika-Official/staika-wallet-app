import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:localizely_sdk/localizely_sdk.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/helpers.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';

// TODO 단순 라우팅 예시 파일. 실제 개발 진행시 삭제 필요
class NavigatorExample extends StatefulWidget {
  const NavigatorExample({Key? key}) : super(key: key);

  @override
  State<NavigatorExample> createState() => _NavigatorExampleState();
}

class _NavigatorExampleState extends State<NavigatorExample> {
  @override
  Widget build(BuildContext context) {
    showForceUpdateDialog(context);

    Localizely.updateTranslations().then((res) {
      print(res);
    });

    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(Lang.of(context).testString("안녕하세요")),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => setState(() {
                      Lang.load(Locale('ko', 'KR'));
                    }),
                    child: Text("한국어"),
                  ),
                  ElevatedButton(
                    onPressed: () => setState(() {
                      Lang.load(Locale('en', 'US'));
                    }),
                    child: Text("English"),
                  )
                ],
              ),
              ElevatedButton(
                onPressed: () => {Get.toNamed(Routes.login)},
                child: Text('로그인'),
              ),
              ElevatedButton(
                onPressed: () => {Get.toNamed(Routes.coinList)},
                child: Text('코인화면'),
              ),
              ElevatedButton(
                onPressed: () => {
                  Get.toNamed(Routes.coinDetail,
                      arguments: {'coinName': 'Staika'})
                },
                child: Text('코인상세'),
              ),
              ElevatedButton(
                onPressed: () => {
                  Get.toNamed(Routes.coinSend,
                      arguments: {'coinName': 'Staika'})
                },
                child: Text('코인 보내기'),
              ),
              ElevatedButton(
                onPressed: () => {
                  Get.toNamed(Routes.coinReceive,
                      arguments: {'coinName': 'Staika'})
                },
                child: Text('코인 받기'),
              ),
              ElevatedButton(
                onPressed: () => {
                  Get.toNamed(Routes.coinTransactions,
                      arguments: {'coinName': 'Staika'})
                },
                child: Text('코인 내역'),
              ),
              ElevatedButton(
                onPressed: () => {Get.toNamed(Routes.verification)},
                child: Text('본인인증'),
              ),
              ElevatedButton(
                onPressed: () => {Get.toNamed(Routes.event)},
                child: Text('이벤트'),
              ),
              ElevatedButton(
                onPressed: () => {Get.toNamed(Routes.preferenceFavourite)},
                child: Text('즐겨찾기'),
              ),
              ElevatedButton(
                onPressed: () => {Get.toNamed(Routes.preferenceNotice)},
                child: Text('공지사항'),
              ),
              ElevatedButton(
                onPressed: () => {Get.toNamed(Routes.preferenceFaq)},
                child: Text('FAQ'),
              ),
              ElevatedButton(
                onPressed: () => {
                  Get.toNamed(Routes.terms, arguments: {'termName': '이용약관'})
                },
                child: Text('약관'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
