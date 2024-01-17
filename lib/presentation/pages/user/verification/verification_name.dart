import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/verification/verification_name_controller.dart';

class VerificationName extends BaseViewWidget<VerificationNameController> {
  VerificationName({Key? key}) : super(key: key, controller: VerificationNameController());

  @override
  Widget buildChildWidget(VerificationNameController? controller) {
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
                      Lang.current.name,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        height: 1,
                      ),
                    ),
                  ),
                  TextField(
                    key: const Key(TestNameKey.input),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      height: 1,
                    ),
                    onChanged: (name) => controller!.updateName(name),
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
                      hintText: Lang.current.enter_name,
                      hintStyle: const TextStyle(
                        color: Color(0xffcfcfcf),
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        height: 1,
                        letterSpacing: -0.5,
                      ),
                    ),
                    cursorColor: Colors.black,
                    keyboardType: TextInputType.name,
                  ),
                  const Divider(
                    height: 12,
                    color: Colors.transparent,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      Lang.current.nationality,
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
                            color: controller!.nationality.value == Nationality.local ? Colors.black : Colors.white,
                            disabledColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: const BorderRadius.all(
                                Radius.circular(10),
                              ),
                              side: controller.nationality.value == Nationality.local
                                  ? BorderSide.none
                                  : const BorderSide(
                                      color: Color(0xffe7e7e7),
                                      width: 2,
                                      style: BorderStyle.solid,
                                    ),
                            ),
                            onPressed: () => controller.updateNationality(Nationality.local),
                            child: Text(
                              Lang.current.domestic,
                              style: TextStyle(
                                color: controller.nationality.value == Nationality.local ? Colors.white : const Color(0xffb7b7b7),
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
                            color: controller.nationality.value == Nationality.foreigner ? Colors.black : Colors.white,
                            disabledColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: const BorderRadius.all(
                                Radius.circular(10),
                              ),
                              side: controller.nationality.value == Nationality.foreigner
                                  ? BorderSide.none
                                  : const BorderSide(
                                      color: Color(0xffe7e7e7),
                                      width: 2,
                                      style: BorderStyle.solid,
                                    ),
                            ),
                            onPressed: () => controller.updateNationality(Nationality.foreigner),
                            child: Text(
                              Lang.current.foreign,
                              style: TextStyle(
                                color: controller.nationality.value == Nationality.foreigner ? Colors.white : const Color(0xffb7b7b7),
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
              onPressed: controller!.isValidNext.isTrue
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
