import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/domain/use_cases/creation_wallet_password_usecase.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';
import 'package:staika_app/presentation/manager/user/join/creation_wallet_password_controller.dart';

class CreationWalletPassword extends BaseViewWidget<CreationWalletPasswordController> {
  CreationWalletPassword({Key? key}) : super(key: key, controller: CreationWalletPasswordController());

  @override
  Widget buildChildWidget(CreationWalletPasswordController? controller) {
    controller!.isOneTime.listen((p0) {
      if (p0) {
        showOneTimeBottom2();
      }
    });
    return Column(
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
                          onChanged: (password) => controller.updatePassword(password),
                        ),
                      ),
                      Obx(() => validatePassword(controller.passwordFormStatus.value)),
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
                            contentPadding: EdgeInsets.symmetric(horizontal: 15),
                            hintText: '비밀번호 확인',
                          ),
                          onChanged: (password) => controller.updatePasswordConfirm(password),
                        ),
                      ),
                      Obx(() => validatePassword(controller.confirmPasswordFormStatus.value)),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Obx(() {
                    return Row(
                      children: [
                        SvgPicture.asset(controller.errorMsg.value.toAsset),
                        Text(
                          controller.errorMsg.value.toStr,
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
              onPressed: controller.isEnableNext.value ? () => {controller.nextStep()} : null,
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
    );
  }

  void showOneTimeBottom2() {
    Get.bottomSheet(
      isScrollControlled: true,
      Container(
        height: 465,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          children: <Widget>[
            Expanded(
              child: Column(
                children: <Widget>[
                  Container(
                    margin: const EdgeInsets.only(top: 70, bottom: 30),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    width: 60,
                    height: 60,
                    clipBehavior: Clip.antiAlias,
                    child: const Image(
                      image: AssetImage("assets/images/ic_alert.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  const Text(
                    '꼭, 확인해주세요!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 22,
                      height: 1,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(top: 20, bottom: 70),
                    child: Text(
                      '스타이카 월렛은 회원님의 비밀번호를\n저장하지 않기 때문에 비밀번호 찾기 또한\n불가능 합니다. 설정하신 비밀번호는\n반드시 안전하게 보관해 주시길 바랍니다.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        height: 24 / 16,
                        color: Color(0xff7b7b7b),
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
      ),
    );
  }

  void showOneTimeBottom() {
    showBottom(
        height: 465,
        contentsWidget: Column(
          children: <Widget>[
            Expanded(
              child: Column(
                children: <Widget>[
                  Container(
                    margin: const EdgeInsets.only(top: 70, bottom: 30),
                    width: 60,
                    height: 60,
                    clipBehavior: Clip.antiAlias,
                    child: const Image(
                      image: AssetImage("assets/images/ic_alert.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  const Text(
                    '꼭, 확인해주세요!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 22,
                      height: 1,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(top: 20, bottom: 70),
                    child: Text(
                      '스타이카 월렛은 회원님의 비밀번호를\n저장하지 않기 때문에 비밀번호 찾기 또한 불가능\n합니다. 설정하신 비밀번호는 반드시 안전하게\n보관해 주시길 바랍니다.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        height: 24 / 16,
                        color: Color(0xff7b7b7b),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 60,
              width: double.infinity,
              margin: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 20.0),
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
        ));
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
    return SvgPicture.asset('assets/images/icons/icon_password_text_confirmed.svg');
  }

  Widget failedSVG() {
    return SvgPicture.asset('assets/images/icons/icon_password_text_failed.svg');
  }
}
