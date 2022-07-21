import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_password_confirm_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/21
/// Time: 5:52 오후
class SendPassWordConfirmView extends BaseViewWidget<SendPasswordConfirmController> {
  SendPassWordConfirmView({Key? key}) : super(key: key, controller: SendPasswordConfirmController());

  @override
  Widget buildChildWidget(SendPasswordConfirmController? controller) {
    controller!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const PageHeaderTitle('안전한 지갑 사용을 위해\n비밀번호를 한번 확인합니다.'),
        Expanded(
          child: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Column(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextField(
                    textInputAction: TextInputAction.done,
                    onSubmitted: (value) =>  controller.isConfirmPassword(errorMessage),
                    obscureText: true,
                    enableSuggestions: false,
                    autocorrect: false,
                    onChanged: (value) => controller.setTextPassWord(value),
                    decoration: const InputDecoration(
                      hintText: '비밀번호를 입력해주세요',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
          margin: const EdgeInsets.only(bottom: 20),
          width: double.infinity,
          height: 60,
          child: Obx(() {
            return ElevatedButton(
              style: ElevatedButton.styleFrom(
                onPrimary: Colors.white,
                primary: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: controller.password.isEmpty ? null : () {
                controller.isConfirmPassword(errorMessage);
              },
              child: const Text('확인'),
            );
          }),
        ),
      ],
    );
  }
  errorMessage(String msg){
    showSnackbar(contentText: Text(msg, textAlign: TextAlign.center,style: const TextStyle(color: Colors.white),),);
  }
}
