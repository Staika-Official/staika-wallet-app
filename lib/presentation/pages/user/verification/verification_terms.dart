import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:staika_app/presentation/pages/user/verification/verification_terms_controller.dart';

class VerificationTerms extends StatelessWidget {
  final VerificationTermsController controller = Get.put(VerificationTermsController());

  VerificationTerms({Key? key}) : super(key: key);

  List<Widget> renderTermsList() {
    return controller.terms
        .map(
          (term) => ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
            leading: InkWell(
              borderRadius: const BorderRadius.all(
                Radius.circular(26),
              ),
              onTap: () => controller.checkTerm(term),
              child: Container(
                width: 26,
                height: 26,
                padding: const EdgeInsets.all(6),
                child: Center(
                  child: SvgPicture.asset(
                    term.isChecked ? 'assets/images/icons/icon_check_theme.svg' : 'assets/images/icons/icon_check_grey.svg',
                  ),
                ),
              ),
            ),
            title: Text('[${term.isRequired ? '필수' : '선택'}] ${term.title}'),
            trailing: GestureDetector(
              onTap: () => {
                Get.toNamed(Routes.terms, arguments: {'termName': term.termCode})
              },
              child: SvgPicture.asset('assets/images/icons/icon_chevron_right_grey.svg'),
            ),
          ),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    controller.getTermsList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: InkWell(
                  borderRadius: BorderRadius.circular(24),
                  onTap: () => Get.back(),
                  child: SvgPicture.asset(
                    fit: BoxFit.fitWidth,
                    'assets/images/icons/icon_chevron_left_black.svg',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Obx(() {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 20,
                ),
                child: Text(
                  Lang.of(context).verification_terms_title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    height: 28 / 22,
                  ),
                ),
              ),
              Expanded(
                child: ListView(shrinkWrap: true, children: [
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                    leading: GestureDetector(
                      onTap: controller.checkAll,
                      child: Container(
                        width: 26,
                        height: 26,
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: controller.allAgreed.value ? const Color(0xff7a7df5) : const Color(0xffE8E8EA),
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
                  ...renderTermsList()
                ]),
              ),
              Container(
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
                  onPressed: controller.allAgreed.value ? () => {} : null,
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
        }),
      ),
    );
  }
}
