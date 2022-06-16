import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/presentation/components/DefaultContainer.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/pages/user/verification/verification_controller.dart';
import 'package:staika_app/presentation/pages/user/verification/verification_header_title.dart';

class VerificationMobile extends StatelessWidget {
  final VerificationController controller = Get.find();

  VerificationMobile({Key? key}) : super(key: key);

  List<Widget> renderTelecomList() {
    return controller.telecomList
        .map(
          (telecom) => SizedBox(
            width: double.infinity,
            child: MaterialButton(
              textColor: Colors.black,
              onPressed: () => controller.updateTelecom(telecom),
              child: Text(telecom),
            ),
          ),
        )
        .toList();
  }

  void showTelecomList() {
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(15.0),
              child: const Text(
                '통신사 선택',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ),
            ...renderTelecomList(),
          ],
        ),
      ),
      isDismissible: false,
    );
  }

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
                      '전화번호',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        height: 1,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color(0xffe7e7e7),
                        style: BorderStyle.solid,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 16),
                          child: GestureDetector(
                            onTap: showTelecomList,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Obx(() {
                                  return controller.telecom.value.isNotEmpty ? Text(controller.telecom.value) : const Text('통신사');
                                }),
                                SvgPicture.asset('assets/images/icons/icon_chevron_down_grey.svg'),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: TextField(
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: '-없이 입력',
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 18,
                              ),
                            ),
                            cursorColor: Colors.black,
                            controller: controller.mobileNumberController,
                            onChanged: (text) => controller.updateDetailString(text, UserInfoType.mobileNumber),
                            keyboardType: TextInputType.number,
                          ),
                        )
                      ],
                    ),
                  ),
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
                onPressed: controller.userMobileNumber.value.isNotEmpty && controller.telecom.value.isNotEmpty ? () => {Get.toNamed(Routes.verificationDetail)} : null,
                child: Text(
                  '다음',
                  style: TextStyle(
                    color: controller.userMobileNumber.value.isNotEmpty && controller.telecom.value.isNotEmpty ? Colors.white : const Color(0xff737373),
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
