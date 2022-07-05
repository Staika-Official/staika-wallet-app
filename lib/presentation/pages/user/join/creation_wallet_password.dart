import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/domain/use_cases/creation_wallet_password_usecase.dart';
import 'package:staika_app/presentation/components/default_container.dart';
import 'package:staika_app/presentation/manager/user/join/creation_wallet_password_controller.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';

class CreationWalletPassword extends StatelessWidget {
  CreationWalletPassword({Key? key}) : super(key: key);

  final CreationWalletPasswordController _controller = Get.put(
      CreationWalletPasswordController(() {
        Get.bottomSheet(
          Builder(
              builder: (context) {
                return Container(
                  height: MediaQuery
                      .of(context)
                      .size
                      .height * 0.55,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30.0),
                        topRight: Radius.circular(30.0)),
                  ),
                  child: Column(
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          children: <Widget>[
                            Container(
                              margin: const EdgeInsets.only(
                                  top: 45, bottom: 25),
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
                              '꼭, 확인해주세요!',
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
                                '스타이카 월렛은 회원님의 비밀번호를\n저장하지 않기 때문에 비밀번호 찾기 또한 불가능\n합니다. 설정하신 비밀번호는 반드시 안전하게\n보관해 주시길 바랍니다.',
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
                        margin: const EdgeInsets.only(
                            left: 20.0, right: 20.0, bottom: 20.0),
                        child: ElevatedButton(
                          key: const Key(TestNameKey.certifiedButton),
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
          const PageHeaderTitle('안전한 지갑 사용을 위해\n비밀번호를 등록해주세요.'),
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
                            key: const Key(TestNameKey.pwInput),
                            obscureText: true,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(horizontal: 15),
                              hintText: '비밀번호',
                            ),
                            onChanged: (password) => _controller.updatePassword(password),
                          ),
                        ),
                        Obx(() =>
                            validatePassword(_controller.passwordFormStatus.value)),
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
                            key: const Key(TestNameKey.pwReInput),
                            obscureText: true,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 15),
                              hintText: '비밀번호 확인',
                            ),
                            onChanged: (password) => _controller.updatePasswordConfirm(password),
                          ),
                        ),
                        Obx(() => validatePassword(_controller.confirmPasswordFormStatus.value)),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Obx(() {
                      return Row(
                        children: [
                          SvgPicture.asset(_controller.errorMsg.value.toAsset),
                          Text(
                            _controller.errorMsg.value.toStr,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xffa4a4a4),
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            width: double.infinity,
            child: Obx(() {
              return MaterialButton(
                key: const Key(TestNameKey.nextButton),
                height: 60,
                elevation: 0,
                color: Colors.black,
                disabledColor: const Color(0xffe8e8e8),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(13),
                  ),
                ),
                onPressed: _controller.isEnableNext.value ? () =>
                {
                  Get.offAllNamed(Routes.joinFinish)
                } : null,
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

  Widget validatePassword(FormStatus status) {
    return Visibility(
      visible: status != FormStatus.empty,
      child: Padding(
        padding: const EdgeInsets.only(right: 15),
        child: status == FormStatus.insufficient ? failedSVG() : confirmedSVG(),
      ),
    );
  }

  Widget confirmedSVG() {
    return SvgPicture.asset(
        'assets/images/icons/icon_password_text_confirmed.svg');
  }

  Widget failedSVG() {
    return SvgPicture.asset(
        'assets/images/icons/icon_password_text_failed.svg');
  }
}
