import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';
import 'package:staika_app/presentation/manager/user/verification/verification_terms_controller.dart';

class VerificationTerms extends BaseViewWidget<VerificationTermsController> {
  VerificationTerms({Key? key}) : super(key: key, controller: VerificationTermsController());

  List<Widget> renderTermsList(VerificationTermsController controller) {
    return controller.terms
        .map(
          (term) => InkWell(
            onTap: () => controller.checkTerm(term),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
              leading: SizedBox(
                width: 26,
                height: 26,
                child: Center(
                  child: SvgPicture.asset(
                    term.isChecked ? 'assets/images/icons/icon_check_theme.svg' : 'assets/images/icons/icon_check_grey.svg',
                  ),
                ),
              ),
              title: Text('[${term.isRequired ? '필수' : '선택'}] ${term.title}'),
              trailing: InkWell(
                borderRadius: BorderRadius.circular(25),
                onTap: () => {
                  Get.toNamed(Routes.terms, arguments: {'termCode': term.termCode})
                },
                child: SvgPicture.asset('assets/images/icons/icon_chevron_right_grey.svg'),
              ),
            ),
          ),
        )
        .toList();
  }

  @override
  Widget buildChildWidget(VerificationTermsController? controller) {
    return Obx(() {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageHeaderTitle(Lang.of(getContext()).verification_terms_title),
          Expanded(
            child: Column(
              children: [
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                  leading: GestureDetector(
                    key: const Key(TestNameKey.checkAllButton),
                    onTap: controller!.checkAll,
                    child: Container(
                      width: 26,
                      height: 26,
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: controller.allAgreed.value ? const Color(0xfff97330) : const Color(0xffdadde4),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          'assets/images/icons/icon_check_white.svg',
                        ),
                      ),
                    ),
                  ),
                  title: const Text('필수항목 모두 동의하기'),
                ),
                ...renderTermsList(controller)
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 15,
            ),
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
              onPressed: controller.allAgreed.value ? () => {Get.toNamed(Routes.verificationName)} : null,
              child: Text(
                '다음',
                style: TextStyle(
                  color: controller.allAgreed.value ? Colors.white : const Color(0xff737373),
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
            ),
          )
        ],
      );
    });
  }
}
