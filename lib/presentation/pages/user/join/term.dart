import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/social_type.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/default_container.dart';
import 'package:staika_app/presentation/manager/user/join/term_controller.dart';
import 'package:staika_app/presentation/manager/user/login_controller.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';

class JoinTerm extends StatelessWidget {
  JoinTerm({Key? key}) : super(key: key);

  final JoinTermController _controller = Get.put(JoinTermController());

  @override
  Widget build(BuildContext context) {
    return DefaultContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const PageHeaderTitle('환영합니다!\n스타이카 입니다.'),
          Expanded(
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  const Padding(
                    padding: EdgeInsets.only(left: 16.0, right: 16.0, top: 24.0),
                    child: Text(
                      '서비스 이용을 위해\n필수 약관에 동의해주세요.',
                      style: TextStyle(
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
                      if (_controller.terms.isNotEmpty) {
                        return ListView(shrinkWrap: true, children: [
                          ListTile(
                            key: const Key(TestNameKey.checkAllButton),
                            onTap: _controller.checkAll,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                            leading: Container(
                              width: 26,
                              height: 26,
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: _controller.allAgreed.value ? const Color(0xff7a7df5) : const Color(0xffE8E8EA),
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  'assets/images/icons/icon_check_white.svg',
                                ),
                              ),
                            ),
                            title: const Text('필수항목 모두 동의하기'),
                          ),
                          ...renderTermsList()
                        ]);
                      }
                      return const Center(
                        child: CircularProgressIndicator(),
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
                    onPrimary: Colors.white,
                    primary: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: _controller.allAgreed.value
                      ? () {
                          // tempdodo
                          final LoginController loginController = Get.find<LoginController>();
                          switch (loginController.socialType) {
                            case SocialType.TEST:
                            case SocialType.KAKAO:
                            case SocialType.GOOGLE:
                              // 지갑생성 비밀번호 UI
                              Get.toNamed(Routes.joinVerificationEmail);
                              break;
                            case SocialType.APPLE:
                              Get.toNamed(Routes.joinVerificationEmail);
                              break;
                          }
                        }
                      : null,
                  child: const Text('다음'));
            }),
          ),
        ],
      ),
    );
  }

  List<Widget> renderTermsList() {
    return _controller.terms
        .map(
          (term) => ListTile(
            onTap: () => _controller.checkTerm(term),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
            leading: InkWell(
              borderRadius: const BorderRadius.all(Radius.circular(26)),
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
                Get.toNamed(Routes.terms, arguments: {'termCode': term.termCode})
              },
              child: SvgPicture.asset('assets/images/icons/icon_chevron_right_grey.svg'),
            ),
          ),
        )
        .toList();
  }
}
