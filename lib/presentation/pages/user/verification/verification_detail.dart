import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/verification/verification_detail_controller.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';

class VerificationDetail extends BaseViewWidget<VerificationDetailController> {
  VerificationDetail({Key? key}) : super(key: key, controller: VerificationDetailController());

  @override
  Widget buildChildWidget(VerificationDetailController? controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeaderTitle(Lang.of(getContext()).verification_detail_title),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    '생년월일',
                    style: TextStyle(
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
                    hintText: "00000000",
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
                ),
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text(
                    '성별',
                    style: TextStyle(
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
                          color: controller!.userGender.value == 'MALE' ? Colors.black : Colors.white,
                          disabledColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: const BorderRadius.all(
                              Radius.circular(10),
                            ),
                            side: controller.userGender.value == 'MALE'
                                ? BorderSide.none
                                : const BorderSide(
                                    color: Color(0xffe7e7e7),
                                    width: 2,
                                    style: BorderStyle.solid,
                                  ),
                          ),
                          onPressed: () => controller.updateGender('MALE'),
                          child: Text(
                            '남성',
                            style: TextStyle(
                              color: controller.userGender.value == 'MALE' ? Colors.white : const Color(0xffb7b7b7),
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
                          color: controller.userGender.value == 'FEMALE' ? Colors.black : Colors.white,
                          disabledColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: const BorderRadius.all(
                              Radius.circular(10),
                            ),
                            side: controller.userGender.value == 'FEMALE'
                                ? BorderSide.none
                                : const BorderSide(
                                    color: Color(0xffe7e7e7),
                                    width: 2,
                                    style: BorderStyle.solid,
                                  ),
                          ),
                          onPressed: () => controller.updateGender('FEMALE'),
                          child: Text(
                            '여성',
                            style: TextStyle(
                              color: controller.userGender.value == 'FEMALE' ? Colors.white : const Color(0xffb7b7b7),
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
      ],
    );
  }
}
