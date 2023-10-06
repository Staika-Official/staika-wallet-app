import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/join/join_term_controller.dart';

class JoinTerm extends BaseViewWidget<JoinTermController> {
  JoinTerm({Key? key}) : super(key: key, controller: JoinTermController());

  @override
  bool setIsLeadingShow({bool isLeadingShow = true}) {
    if (Get.previousRoute.isEmpty) {
      return false;
    }
    return Get.previousRoute != Get.currentRoute;
  }

  List<Widget> renderTermsList(JoinTermController controller) {
    return controller.terms
        .map(
          (term) => ListTile(
            onTap: () => controller.checkTerm(term),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
            leading: InkWell(
              borderRadius: const BorderRadius.all(Radius.circular(26)),
              child: SizedBox(
                width: 24,
                height: 24,
                child: Center(
                  child: SvgPicture.asset(
                    term.isChecked ? 'assets/images/icons/icon_check_theme.svg' : 'assets/images/icons/icon_check_grey.svg',
                  ),
                ),
              ),
            ),
            title: Text('[${term.isRequired ? Lang.current.required : Lang.current.optional}] ${term.title}'),
            trailing: GestureDetector(
              onTap: () => {
                Get.toNamed(Routes.terms, arguments: {'term': term})
              },
              child: Container(width: 33, height: 33, color: Colors.transparent, child: SvgPicture.asset('assets/images/icons/icon_chevron_right_grey.svg', fit: BoxFit.scaleDown)),
            ),
          ),
        )
        .toList();
  }

  @override
  Widget buildChildWidget(JoinTermController? controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        PageHeaderTitle(Lang.current.welcome_to_staika),
        Expanded(
          child: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 24.0),
                  child: Text(
                    Lang.current.agree_to_required_terms,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      height: 28 / 22,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 8.0,
                ),
                const Divider(
                  thickness: 0.7,
                  color: Color.fromARGB(255, 218, 221, 228),
                ),
                const SizedBox(
                  height: 8.0,
                ),
                Expanded(
                  child: Obx(() {
                    return ListView(
                      shrinkWrap: true,
                      children: <Widget>[
                        Visibility(
                          visible: controller!.terms.isNotEmpty,
                          child: ListTile(
                            key: const Key('checkAll'),
                            onTap: controller.checkAll,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                            leading: Container(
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
                            title: Text(Lang.current.agree_to_all),
                          ),
                        ),
                        ...renderTermsList(controller),
                      ],
                    );
                  }),
                ),
              ],
            ),
          ),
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
              onPressed: controller!.isRequiredAgreed.value
                  ? () {
                      controller.agreeJoinTerms();
                    }
                  : null,
              child: Text(Lang.current.next),
            );
          }),
        ),
      ],
    );
  }
}
