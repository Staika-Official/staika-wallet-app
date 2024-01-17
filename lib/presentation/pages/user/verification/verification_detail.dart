import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/verification/verification_detail_controller.dart';

class VerificationDetail extends BaseViewWidget<VerificationDetailController> {
  VerificationDetail({Key? key}) : super(key: key, controller: VerificationDetailController());

  @override
  Widget buildChildWidget(VerificationDetailController? controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeaderTitle(Lang.current.verification_detail_title),
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      Lang.current.date_of_birth,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        height: 1,
                      ),
                    ),
                  ),
                  TextField(
                    key: const Key(TestNameKey.birthdayInput),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      height: 1,
                    ),
                    onChanged: (dob) => controller!.updateBirthday(dob),
                    controller: controller!.textEditingController,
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
                      hintText: "yyyyMMdd",
                      hintStyle: const TextStyle(
                        color: Color(0xffcfcfcf),
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        height: 1,
                        letterSpacing: -0.5,
                      ),
                      counterText: "",
                    ),
                    maxLength: 8,
                    cursorColor: Colors.black,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                  ),
                  const Divider(
                    height: 12,
                    color: Colors.transparent,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      Lang.current.gender,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        height: 1,
                      ),
                    ),
                  ),
                  Obx(() {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: MaterialButton(
                            key: const Key(TestNameKey.manButton),
                            height: 55,
                            elevation: 0,
                            focusElevation: 0,
                            highlightElevation: 0,
                            color: controller.userGender.value == Gender.male ? Colors.black : Colors.white,
                            disabledColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: const BorderRadius.all(
                                Radius.circular(10),
                              ),
                              side: controller.userGender.value == Gender.male
                                  ? BorderSide.none
                                  : const BorderSide(
                                      color: Color(0xffe7e7e7),
                                      width: 2,
                                      style: BorderStyle.solid,
                                    ),
                            ),
                            onPressed: () => controller.updateGender(Gender.male),
                            child: Text(
                              Lang.current.male,
                              style: TextStyle(
                                color: controller.userGender.value == Gender.male ? Colors.white : const Color(0xffb7b7b7),
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        const Divider(
                          indent: 10,
                        ),
                        Expanded(
                          child: MaterialButton(
                            key: const Key(TestNameKey.femaleButton),
                            height: 55,
                            elevation: 0,
                            focusElevation: 0,
                            highlightElevation: 0,
                            color: controller.userGender.value == Gender.female ? Colors.black : Colors.white,
                            disabledColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: const BorderRadius.all(
                                Radius.circular(10),
                              ),
                              side: controller.userGender.value == Gender.female
                                  ? BorderSide.none
                                  : const BorderSide(
                                      color: Color(0xffe7e7e7),
                                      width: 2,
                                      style: BorderStyle.solid,
                                    ),
                            ),
                            onPressed: () => controller.updateGender(Gender.female),
                            child: Text(
                              Lang.current.female,
                              style: TextStyle(
                                color: controller.userGender.value == Gender.female ? Colors.white : const Color(0xffb7b7b7),
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  })
                ],
              ),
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
              onPressed: controller.isValidNext.isTrue
                  ? () {
                      FocusScope.of(getContext()).requestFocus(FocusNode());
                      controller.next();
                    }
                  : null,
              child: Text(
                Lang.current.next,
                style: TextStyle(
                  color: controller.isValidNext.isTrue ? Colors.white : const Color(0xff737373),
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
