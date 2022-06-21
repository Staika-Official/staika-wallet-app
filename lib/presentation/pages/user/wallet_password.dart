import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/presentation/components/default_container.dart';
import 'package:staika_app/presentation/pages/user/password_controller.dart';
import 'package:staika_app/presentation/pages/user/verification/verification_header_title.dart';

class WalletPassword extends StatelessWidget {
  final PasswordController controller = Get.put(PasswordController());

  WalletPassword({Key? key}) : super(key: key);

  Widget validatePassword(text) {
    if (text.length > 5) {
      return Padding(
        padding: const EdgeInsets.only(right: 15),
        child: SvgPicture.asset('assets/images/icons/icon_password_text_confirmed.svg'),
      );
    } else if (text.length <= 5 && text.length > 0) {
      return Padding(
        padding: const EdgeInsets.only(right: 15),
        child: SvgPicture.asset('assets/images/icons/icon_password_text_failed.svg'),
      );
    } else {
      return Container();
    }
  }

  Widget validateBoth() {
    if (controller.password.value.length > 5 || controller.confirmPassword.value.length > 5) {
      return SvgPicture.asset('assets/images/icons/icon_password_valid.svg');
    } else if (controller.password.value.length <= 5 && controller.password.value.isNotEmpty || controller.confirmPassword.value.length <= 5 && controller.confirmPassword.value.isNotEmpty) {
      return SvgPicture.asset('assets/images/icons/icon_password_invalid.svg');
    } else {
      return SizedBox(
        width: 18,
        height: 18,
        child: Center(
          child: Container(
            width: 4,
            height: 4,
            decoration: BoxDecoration(
              color: const Color(0xffd9d9d9),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Timer(Duration(seconds: 2), () {
    // });

    // if (controller.isLoaded.value) {
    //   showWarning();
    // }

    return DefaultContainer(
      child: Obx(() {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const VerificationHeaderTitle('안전한 지갑 사용을 위해\n비밀번호를 등록해주세요.'),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: const Color(0xffe7e7e7),
                          style: BorderStyle.solid,
                          width: 2,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(horizontal: 15),
                                hintText: '비밀번호',
                              ),
                              controller: controller.passwordController,
                              onChanged: (password) => controller.updatePassword(password, "PW"),
                            ),
                          ),
                          validatePassword(controller.password.value),
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: const Color(0xffe7e7e7),
                          style: BorderStyle.solid,
                          width: 2,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(horizontal: 15),
                                hintText: '비밀번호 확인',
                              ),
                              controller: controller.confirmPasswordController,
                              onChanged: (password) => controller.updatePassword(password, "PW_CONFIRM"),
                            ),
                          ),
                          validatePassword(controller.confirmPassword.value),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Row(
                        children: [
                          validateBoth(),
                          const Text(
                            '8~16자로 영문, 숫자, 특수문자를 조합해주세요.',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xffa4a4a4),
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              width: double.infinity,
              child: MaterialButton(
                height: 60,
                elevation: 0,
                color: Colors.black,
                disabledColor: const Color(0xffe8e8e8),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(13),
                  ),
                ),
                onPressed: controller.confirmPassword.isNotEmpty ? () => {Get.toNamed(Routes.coinList)} : null,
                child: const Text(
                  '확인',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
              ),
            )
          ],
        );
      }),
    );
  }
}
