import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/manager/user/join/finish_join_controller.dart';

class FinishJoin extends BaseViewWidget<FinishJoinController> {
  FinishJoin({Key? key})
      : super(key: key, controller: FinishJoinController(), useDefaultContainer: false);

  @override
  bool setIsLeadingShow({bool isLeadingShow = true}) {
    return false;
  }

  @override
  Widget buildChildWidget(FinishJoinController? controller) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const <Widget>[
                  SizedBox(
                    width: 121,
                      height: 138,

                      child: Image(image: AssetImage("assets/images/ic_staika.png"),fit: BoxFit.contain,)),
                  SizedBox(height: 24.0),
                  Text(
                    '회원가입이 완료 되었습니다.',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 24.0),
                  Text(
                    '이제 스타이카와 함께 편안한\n디지털 자산관리를 시작해보세요.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 16,
                        color: Color.fromARGB(255, 165, 165, 165),
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 24.0),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  child: const Text(
                    '친구 초대코드 입력하러가기 >>',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color.fromARGB(255, 58, 58, 58)),
                  ),
                  onTap: () {
                    // tododo
                  },
                ),
              ],
            ),
            const SizedBox(
              height: 16.0,
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              width: double.infinity,
              child: MaterialButton(
                key: const Key('next'),
                height: 60,
                elevation: 0,
                color: Colors.black,
                disabledColor: const Color(0xffe8e8e8),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(13),
                  ),
                ),
                onPressed: () {
                  Get.offAndToNamed(Routes.coinList);
                },
                child: const Text(
                  '확인',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
