import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/presentation/components/DefaultContainer.dart';
import 'package:staika_app/presentation/manager/user/join/verification_email_controller.dart';
import 'package:staika_app/presentation/pages/user/verification/verification_header_title.dart';

class VerificationEmail extends StatelessWidget {
  VerificationEmail({Key? key}) : super(key: key);

  final VerificationEmailController _controller = Get.put(VerificationEmailController());

  @override
  Widget build(BuildContext context) {
    return DefaultContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const VerificationHeaderTitle('앗! 소셜 로그인 이메일 공유를\n원치 않으셨군요.'),
            Expanded(
              child: SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    const Padding(
                      padding: EdgeInsets.only(
                          left: 16.0, right: 16.0, top: 48.0),
                      child: Text('그렇다면 저희가 연락 가능한\n이메일 주소를 입력해주세요.',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          height: 28 / 22,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 16.0,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: TextField(
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          height: 1,
                        ),
                        onChanged: (email) => _controller.setEmail(email),
                        decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color(0xffE7E7E7),
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: const BorderSide(
                              color: Color(0xffE7E7E7),
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          hintText: "이메일 주소",
                          hintStyle: const TextStyle(
                            color: Color(0xffcfcfcf),
                          ),
                        ),
                        cursorColor: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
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
                    onPressed: _controller.isValidEmail.value ? () {
                      Get.toNamed(Routes.joinVerificationEmailConfirm);
                    } : null,
                    child: const Text('인증 코드 발송')
                );
              }),
            ),
          ],
        )
    );
  }
}
