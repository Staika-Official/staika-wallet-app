import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/verification/verification_name_controller.dart';

import 'package:staika_app/presentation/components/page_header_title.dart';

class VerificationName extends BaseViewWidget<VerificationNameController> {
  VerificationName({Key? key}) : super(key: key, controller: VerificationNameController());

  @override
  Widget buildChildWidget(VerificationNameController? controller) {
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
                    '이름',
                    style: TextStyle(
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
                    hintText: "이름을 입력해주세요",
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
              onPressed: controller!.userName.value.isNotEmpty ? (){
                FocusScope.of(getContext()).requestFocus(FocusNode());
                Get.toNamed(Routes.verificationDetail);
              } : null,
              child: Text(
                '다음',
                style: TextStyle(
                  color: controller.userName.value.isNotEmpty ? Colors.white : const Color(0xff737373),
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
