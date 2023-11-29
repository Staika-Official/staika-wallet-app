import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/error_view_mixin.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/join/verification_email_confirm_controller.dart';

class VerificationEmailConfirm extends BaseViewWidget<VerificationEmailConfirmController> {
  VerificationEmailConfirm({Key? key}) : super(key: key, controller: VerificationEmailConfirmController());

  @override
  bool setIsLeadingShow({bool isLeadingShow = true}) {
    if (Get.previousRoute.isEmpty) {
      return false;
    }
    return Get.previousRoute != Get.currentRoute;
  }

  @override
  Widget buildChildWidget(VerificationEmailConfirmController? controller) {
    controller!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Expanded(
          child: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Obx(() {
                    return PageHeaderTitle('${controller.email}\n${Lang.current.verification_code_sent}');
                  }),
                  Padding(
                    padding: const EdgeInsets.only(left: 32.0, right: 16.0, top: 24.0),
                    child: Text(
                      Lang.current.verification_code,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Color.fromARGB(255, 183, 183, 183),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 8.0,
                  ),
                  Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Stack(
                        alignment: Alignment.centerRight,
                        children: <Widget>[
                          TextField(
                            key: const Key(TestNameKey.emailInput),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              height: 1,
                            ),
                            onChanged: (code) => controller.setCode(code),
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
                              hintText: Lang.current.enter_verification_code,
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
                          Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: Obx(() {
                              return Text(
                                controller.time.value,
                                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color.fromARGB(255, 222, 0, 0)),
                              );
                            }),
                          ),
                        ],
                      )),
                  Padding(
                    padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0),
                    child: Obx(() {
                      return Text(
                        controller.errorMsg.value,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color.fromARGB(255, 235, 0, 0),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              key: const Key(TestNameKey.emailReInput),
              child: Text(
                Lang.current.enter_email_again,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  decoration: TextDecoration.underline,
                  color: Color.fromARGB(255, 165, 165, 165),
                ),
              ),
              onTap: () {
                Get.back();
              },
            ),
          ],
        ),
        const SizedBox(
          height: 16.0,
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
              onPressed: controller.validConfirm.value
                  ? () {
                      FocusScope.of(getContext()).requestFocus(FocusNode());
                      controller.confirmCode();
                    }
                  : null,
              child: Text(Lang.current.confirm),
            );
          }),
        ),
      ],
    );
  }

  @override
  void showErrorMessage(ErrorMessageEvent event, ErrorView view) {
    view.singleErrorBottomWidget(event.message, () => Get.back());
  }
}
