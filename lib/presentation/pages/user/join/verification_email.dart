import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/join/verification_email_controller.dart';

class VerificationEmail extends BaseViewWidget<VerificationEmailController> {
  VerificationEmail({Key? key}) : super(key: key, controller: VerificationEmailController());

  @override
  bool setIsLeadingShow({bool isLeadingShow = true}) {
    if (Get.previousRoute.isEmpty) {
      return false;
    }
    return Get.previousRoute != Get.currentRoute;
  }

  @override
  Widget buildChildWidget(VerificationEmailController? controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        PageHeaderTitle(Lang.current.not_want_to_share_email),
        Expanded(
          child: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 24.0),
                  child: Text(
                    Lang.current.contactable_email,
                    style: const TextStyle(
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
                    key: const Key(TestNameKey.emailInput),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      height: 1,
                    ),
                    onChanged: (email) => controller!.setEmail(email),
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
                      hintText: Lang.current.contactable_email,
                      hintStyle: const TextStyle(
                        color: Color(0xffcfcfcf),
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        height: 1,
                        letterSpacing: -0.5,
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
                key: const Key(TestNameKey.nextButton),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
                onPressed: controller!.isValidEmail.value
                    ? () {
                        FocusScope.of(getContext()).requestFocus(FocusNode());
                        controller.sendEmail();
                      }
                    : null,
                child: Text(Lang.current.send_verification_code));
          }),
        ),
      ],
    );
  }
}
