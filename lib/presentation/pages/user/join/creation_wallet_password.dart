import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:kakao_flutter_sdk/kakao_flutter_sdk.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/presentation/components/default_container.dart';
import 'package:staika_app/presentation/manager/user/join/creation_wallet_password_controller.dart';
import 'package:staika_app/presentation/pages/user/verification/verification_header_title.dart';

class CreationWalletPassword extends StatelessWidget {
  CreationWalletPassword({Key? key}) : super(key: key);

  final CreationWalletPasswordController _controller = Get.put(CreationWalletPasswordController(
    () {
      Get.bottomSheet(
        Builder(
            builder: (context) {
              return Container(
                height : MediaQuery.of(context).size.height * 0.5,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(50.0), topRight: Radius.circular(50.0)),
                ),
                child: Column(
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        children: <Widget>[
                          Container(
                            margin: const EdgeInsets.only(top: 60, bottom: 25),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            width: 80,
                            height: 80,
                            clipBehavior: Clip.antiAlias,
                            child: Image.network(
                              "https://picsum.photos/80/80",
                              fit: BoxFit.cover,
                            ),
                          ),
                          const Text(
                            '확인해주세요',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 22,
                              height: 30 / 22,
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(top: 14),
                            child: Text(
                              '스타이카 월렛은 회원님의 비밀번호를\n저장하지 않기 때문에 비밀번호 찾기 또한\n불가능 합니다. 설정하신 비밀번호는\n반드시 안전하게 보관해 주시길 바랍니다.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                                height: 24 / 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 60,
                      width: double.infinity,
                      margin: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 35.0),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          onPrimary: Colors.white,
                          primary: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () => Get.back(),
                        child: const Text('확인했습니다'),
                      ),
                    ),
                  ],
                ),
              );
            }
        ),
      );
    },
  ));

  @override
  Widget build(BuildContext context) {
    return DefaultContainer(
      child: Column(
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
                    child: Obx(() {
                      return Row(
                        children: [
                          Expanded(
                            child: TextField(
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(horizontal: 15),
                                hintText: '비밀번호',
                              ),
                              onChanged: (password) => _controller.updatePassword(password, "PW"),
                            ),
                          ),
                          validatePassword(_controller.password.value),
                        ],
                      );
                    }),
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
                    child: Obx(() {
                      return Row(
                        children: [
                          Expanded(
                            child: TextField(
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(horizontal: 15),
                                hintText: '비밀번호 확인',
                              ),
                              onChanged: (password) => _controller.updatePassword(password, "PW_CONFIRM"),
                            ),
                          ),
                          validatePassword(_controller.confirmPassword.value),
                        ],
                      );
                    }),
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
            child: Obx(() {
              return MaterialButton(
                height: 60,
                elevation: 0,
                color: Colors.black,
                disabledColor: const Color(0xffe8e8e8),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(13),
                  ),
                ),
                onPressed: _controller.confirmPassword.isNotEmpty ? () => {Get.toNamed(Routes.joinFinish)} : null,
                child: const Text(
                  '확인',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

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
    if (_controller.password.value.length > 5 || _controller.confirmPassword.value.length > 5) {
      return SvgPicture.asset('assets/images/icons/icon_password_valid.svg');
    } else if (_controller.password.value.length <= 5 && _controller.password.value.isNotEmpty || _controller.confirmPassword.value.length <= 5 && _controller.confirmPassword.value.isNotEmpty) {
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
}
