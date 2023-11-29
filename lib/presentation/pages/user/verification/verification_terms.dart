import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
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
              title: Text('[${term.isRequired ? Lang.current.required : Lang.current.optional}] ${term.title}'),
              trailing: GestureDetector(
                onTap: () => Get.toNamed(Routes.terms, arguments: {'term': term}),
                child: Container(
                    width: 33,
                    height: 33,
                    color: Colors.transparent,
                    child: SvgPicture.asset(
                      'assets/images/icons/icon_chevron_right_grey.svg',
                      fit: BoxFit.scaleDown,
                    )),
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
          PageHeaderTitle(Lang.current.verification_terms_title),
          Expanded(
            child: Column(
              children: [
                ListTile(
                  onTap: controller!.checkAll,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                  leading: GestureDetector(
                    key: const Key(TestNameKey.checkAllButton),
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
                  title: Text(Lang.current.agree_to_required_items),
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
              onPressed: controller.isRequiredAgreed.value ? () => {controller.next()} : null,
              child: Text(
                Lang.current.next,
                style: TextStyle(
                  color: controller.isRequiredAgreed.value ? Colors.white : const Color(0xff737373),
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
