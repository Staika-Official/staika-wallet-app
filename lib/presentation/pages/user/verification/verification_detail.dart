import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/user_info_type.dart';
import 'package:staika_app/presentation/components/default_container.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/pages/user/verification/verification_controller.dart';
import 'package:staika_app/presentation/pages/user/verification/verification_header_title.dart';

class VerificationDetail extends StatelessWidget {
  final VerificationController controller = Get.find();

  VerificationDetail({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          VerificationHeaderTitle(Lang.of(context).verification_detail_title),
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
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      height: 1,
                    ),
                    controller: controller.birthdayController,
                    onChanged: (text) => controller.updateDetailString(text, UserInfoType.birthday),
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
                      ),
                    ),
                    cursorColor: Colors.black,
                    keyboardType: TextInputType.name,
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
                            height: 55,
                            elevation: 0,
                            focusElevation: 0,
                            highlightElevation: 0,
                            color: controller.userGender.value == 'MALE' ? Colors.black : Colors.white,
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
          Obx(() {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              width: double.infinity,
              child: MaterialButton(
                height: 60,
                elevation: 0,
                color: Colors.black,
                disabledColor: const Color(0xffe8e8e8),
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(
                    Radius.circular(13),
                  ),
                ),
                onPressed: controller.userGender.value.isNotEmpty && controller.userBirthday.value.isNotEmpty ? () => {Get.toNamed(Routes.verificationMobile)} : null,
                child: Text(
                  '다음',
                  style: TextStyle(
                    color: controller.userGender.value.isNotEmpty && controller.userBirthday.value.isNotEmpty ? Colors.white : const Color(0xff737373),
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
