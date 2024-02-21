import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/verification/verification_secret_key_controller.dart';

class VerificationSecretKey extends BaseViewWidget<VerificationSecretKeyController> {
  VerificationSecretKey({Key? key}) : super(key: key, controller: VerificationSecretKeyController(), resizeToAvoidBottomInset: false);

  @override
  bool setIsLeadingShow({bool isLeadingShow = true}) {
    return false;
  }

  @override
  Widget buildChildWidget(VerificationSecretKeyController? controller) {
    return GestureDetector(
      onTap: FocusScope.of(getContext()).unfocus,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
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
                    text: '${Lang.current.verification_needed_title.split('\n')[0]}\n',
                  ),
                  TextSpan(
                    text: Lang.current.verification_needed_title.split('\n')[1],
                    style: const TextStyle(color: Color(0xFFF97330)),
                  ),
                  TextSpan(
                    text: ' ${Lang.current.verification_needed_title.split('\n')[2]}',
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 50),
            child: Text(
              Lang.current.verification_needed_before_use,
              style: TextStyle(color: Color(0xffA5A5A5)),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Stack(
                children: [
                  TextField(
                    cursorColor: Colors.black,
                    obscureText: true,
                    decoration: InputDecoration(
                      border: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xffF2F3F5))),
                      focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Colors.black)),
                      contentPadding: const EdgeInsets.only(left: 0, right: 40),
                      hintText: Lang.current.enter_transfer_password,
                      hintStyle: const TextStyle(
                        color: Color(0xffcfcfcf),
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        height: 1,
                        letterSpacing: -0.5,
                      ),
                    ),
                    onChanged: (password) => controller!.updatePassword(password),
                    onSubmitted: (value) => controller!.nextStep(),
                  ),
                  // Positioned(
                  //   right: -10,
                  //   top: 14,
                  //   child: Obx(() => validatePassword(controller!.passwordFormStatus.value)),
                  // ),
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
                onPressed: controller!.isEnableNext.value ? () => {controller.nextStep()} : null,
                child: Text(
                  Lang.current.confirm_transfer_password,
                  style: TextStyle(
                    color: controller.isEnableNext.value ? Colors.white : const Color(0xFF737373),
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
}
