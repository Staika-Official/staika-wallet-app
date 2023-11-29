import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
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
        Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 10,
            horizontal: 20,
          ),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.8,
                fontSize: 22,
                height: 30 / 22,
              ),
              children: [
                TextSpan(
                  text: '${Lang.current.confirm_password_for_safety.split('\n')[0]}\n',
                ),
                TextSpan(
                  text: Lang.current.confirm_password_for_safety.split('\n')[1],
                  style: const TextStyle(color: Color(0xFFF97330)),
                ),
                TextSpan(
                  text: Lang.current.confirm_password_for_safety.split('\n')[2],
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Column(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextField(
                    cursorColor: Colors.black,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (value) => controller.isConfirmPassword(errorMessage),
                    obscureText: true,
                    enableSuggestions: false,
                    autocorrect: false,
                    onChanged: (value) => controller.setTextPassWord(value),
                    decoration: InputDecoration(
                      hintText: Lang.current.enter_transfer_password,
                      hintStyle: const TextStyle(
                        color: Color(0xffcfcfcf),
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        height: 1,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                ),
                // Text(
                //   '8~16자로 영문, 숫자, 특수문자가 조합되어 있습니다.',
                //   style: const TextStyle(
                //     fontSize: 14,
                //     fontWeight: FontWeight.w500,
                //     color: Color(0xffa4a4a4),
                //   ),
                // ),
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
                foregroundColor: Colors.white,
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 0,
              ),
              onPressed: controller.password.isEmpty
                  ? null
                  : () {
                      controller.isConfirmPassword(errorMessage);
                    },
              child: Text(Lang.current.confirm),
            );
          }),
        ),
      ],
    );
  }

  errorMessage(String msg) {
    showSnackBar(contentText: msg);
  }
}
