import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/verification/verification_cert_code_controller.dart';

class VerificationCertCode extends BaseViewWidget<VerificationCertCodeController> {
  VerificationCertCode({Key? key}) : super(key: key, controller: VerificationCertCodeController());

  void showConfirmationSnackbar() {
    Fluttertoast.showToast(msg: Lang.current.verification_code_sent_again);
  }

  void showVerificationResult() {
    Fluttertoast.showToast(msg: '\u{1F389} ${Lang.current.identity_verification_completed} \u{1F389}', toastLength: Toast.LENGTH_LONG);
    // Get.offAllNamed(Routes.preferences);
  }

  @override
  Widget buildChildWidget(VerificationCertCodeController? controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeaderTitle(Lang.current.verification_cert_code_title),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    Lang.current.verification_code,
                    style: const TextStyle(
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
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: Lang.current.enter_verification_code,
                              hintStyle: const TextStyle(
                                color: Color(0xffcfcfcf),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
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
                        SizedBox(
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
                          child: Obx(() {
                            bool finished = controller.countdownTime.value.inSeconds == 0;
                            return SizedBox(
                              height: 35,
                              width: 74,
                              child: MaterialButton(
                                color: finished ? const Color.fromARGB(255, 0, 0, 0) : const Color.fromARGB(255, 207, 207, 207),
                                elevation: 0,
                                highlightElevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                onPressed: () {
                                  if (finished) {
                                    showConfirmationSnackbar();
                                    controller.resendIdentityCode();
                                  }
                                },
                                child: Text(
                                  Lang.current.resend,
                                  style: TextStyle(
                                    color: finished ? const Color.fromARGB(255, 255, 255, 255) : const Color.fromARGB(255, 255, 255, 255),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    height: 1,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  );
                }),
                Obx(() {
                  return Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      controller!.errorMsg.value,
                      style: const TextStyle(
                        color: Color(0xffEB0000),
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        height: 20 / 14,
                      ),
                    ),
                  );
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
              onPressed: controller!.isFormValid.isTrue
                  ? () {
                      FocusScope.of(getContext()).requestFocus(FocusNode());
                      controller.next(showVerificationResult);
                    }
                  : null,
              child: Text(
                Lang.current.confirm,
                style: TextStyle(
                  color: controller.isFormValid.isTrue ? Colors.white : const Color(0xff737373),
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
