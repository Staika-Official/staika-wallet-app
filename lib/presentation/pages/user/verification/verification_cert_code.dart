import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/verification/verification_cert_code_controller.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';

class VerificationCertCode extends BaseViewWidget<VerificationCertCodeController> {
  VerificationCertCode({Key? key}) : super(key: key, controller: VerificationCertCodeController());

  void showConfirmationSnackbar() {
    showSnackbar(
      contentText: const Text(
        '인증코드가 재전송 되었습니다.',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
          fontSize: 16,
          height: 1,
        ),
      ),
    );
  }

  void showVerificationResult() {
    showSnackbar(
      contentText: const Text(
        '\u{1F389} 본인인증이 완료되었습니다. \u{1F389}',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
          fontSize: 16,
          height: 1,
        ),
      ),
    );
  }

  @override
  Widget buildChildWidget(VerificationCertCodeController? controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeaderTitle(Lang.of(getContext()).verification_cert_code_title),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    '인증코드',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      height: 1,
                    ),
                  ),
                ),
                Obx(() {
                  return Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: controller!.countdownTime.value.inSeconds == 0 ? const Color(0xffEF0000) : const Color(0xffe7e7e7),
                        style: BorderStyle.solid,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: TextField(
                            key: const Key(TestNameKey.input),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: '인증 코드 입력',
                              hintStyle: TextStyle(
                                color: Color(0xffcfcfcf),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 0,
                              ),
                              counterText: "",
                            ),
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              height: 1,
                            ),
                            maxLength: 6,
                            cursorColor: Colors.black,
                            onChanged: (code) => controller.updateCertCode(code),
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        Container(
                          width: 40,
                          child: Text(
                            controller.countdownString.value,
                            style: const TextStyle(
                              color: Color(0xffde0000),
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: SizedBox(
                            height: 35,
                            width: 74,
                            child: MaterialButton(
                              color: const Color(0xff7b7b7b),
                              elevation: 0,
                              highlightElevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                              onPressed: () {
                                showConfirmationSnackbar();
                                controller.startTimer();
                              },
                              child: const Text(
                                '재전송',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  height: 1,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                Obx(() {
                  if (controller!.countdownTime.value.inSeconds == 0) {
                    return const Padding(
                      padding: EdgeInsets.only(top: 10),
                      child: Text(
                        '인증번호가 유효하지 않습니다.\n다시 시도해 주세요.',
                        style: TextStyle(
                          color: Color(0xffEB0000),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 20 / 14,
                        ),
                      ),
                    );
                  } else {
                    return Container();
                  }
                }),
              ],
            ),
          ),
        ),
        Obx(() {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            width: double.infinity,
            child: MaterialButton(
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
              onPressed: controller!.certCode.value.isNotEmpty && controller.certCode.value.length == 6
                  ? () {
                      showVerificationResult();
                      Get.offAllNamed(Routes.preferences);
                    }
                  : null,
              child: Text(
                '확인',
                style: TextStyle(
                  color: controller.certCode.value.isNotEmpty && controller.certCode.value.length == 6 ? Colors.white : const Color(0xff737373),
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
