import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';
import 'package:staika_app/presentation/manager/user/withdraw_account_controller.dart';

class WithdrawAccount extends BaseViewWidget<WithdrawAccountController> {
  WithdrawAccount({Key? key}) : super(key: key, controller: WithdrawAccountController());

  @override
  Widget setAppBarTitleChildWidget(WithdrawAccountController? controller) {
    return const Text(
      '회원 탈퇴 신청',
      style: TextStyle(
        color: Colors.black,
        fontSize: 16,
        fontWeight: FontWeight.w500,
        height: 18 / 16,
      ),
    );
  }

  @override
  Widget buildChildWidget(WithdrawAccountController? controller) {
    return controller!.isWithdrawable.value ? WithdrawConfirm() : const WithdrawInfo();
  }
}

class WithdrawConfirm extends StatelessWidget {
  WithdrawAccountController controller = Get.find();

  WithdrawConfirm({Key? key}) : super(key: key);

  void showConfirmation() {
    Get.bottomSheet(
      isDismissible: false,
      Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(36.0),
                child: Text(
                  '탈퇴에 최종 동의하십니까?',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    height: 1,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      flex: 2,
                      child: MaterialButton(
                        height: 60,
                        elevation: 0,
                        color: const Color(0xffe8e8e8),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(13),
                          ),
                        ),
                        onPressed: () => {Get.toNamed(Routes.withdrawComplete)},
                        child: const Text(
                          '네',
                          style: TextStyle(
                            color: Color(0xff737373),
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
                      flex: 3,
                      child: MaterialButton(
                        height: 60,
                        elevation: 0,
                        color: Colors.black,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(13),
                          ),
                        ),
                        onPressed: () => Get.back(),
                        child: const Text(
                          '아니오',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const PageHeaderTitle('스타이카에서 제공하는\n모든 혜택이 사라지게됩니다.\n\n정말 탈퇴 하시겠어요?'),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(
              top: 45,
            ),
            child: Column(
              children: [
                Obx(() {
                  return InkWell(
                    onTap: () => controller.checkAllSteps(),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            controller.checkAll.value ? 'assets/images/icons/icon_check_all_checked.svg' : 'assets/images/icons/icon_check_all_unchecked.svg',
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 6),
                            child: Text(
                              '탈퇴 전 꼭 확인해주세요.',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                height: 1,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                }),
                const Divider(
                  color: Color(0xffe7e7e7),
                  height: 0,
                  indent: 20,
                  endIndent: 20,
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Obx(() {
                    return InkWell(
                      onTap: () => controller.checkStep(),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                              controller.check1.value ? 'assets/images/icons/icon_check_theme.svg' : 'assets/images/icons/icon_check_grey.svg',
                            ),
                            const Padding(
                              padding: EdgeInsets.only(left: 6, top: 5, bottom: 5),
                              child: Text(
                                '코인, 지갑, 거래내역 등을 복구하실 수 없습니다.',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  height: 1,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  }),
                ),
                Obx(() {
                  return InkWell(
                    onTap: () => controller.checkStep(),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SvgPicture.asset(
                            controller.check2.value ? 'assets/images/icons/icon_check_theme.svg' : 'assets/images/icons/icon_check_grey.svg',
                          ),
                          const Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(left: 6, top: 5, bottom: 5),
                              child: Text(
                                '스타이카와 연동된 P2E 게임 등 연관된 서비스를 원활하게 이용할 수 없습니다.',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  height: 1,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
        Obx(() {
          return Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 15,
            ),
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
              onPressed: controller.checkAll.value ? () => showConfirmation() : null,
              child: Text(
                '다음',
                style: TextStyle(
                  color: controller.checkAll.value ? Colors.white : const Color(0xff737373),
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
            ),
          );
        })
      ],
    );
  }
}

class WithdrawInfo extends StatelessWidget {
  const WithdrawInfo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageHeaderTitle('가지고 계신 코인을\n모두 소진한 후 탈퇴가 가능합니다.'),
        Padding(
          padding: const EdgeInsets.only(
            top: 120,
            left: 20,
            right: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '코인 별 잔여 잔고는 아래와 같습니다.',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
              const Divider(
                color: Color(0xffe7e7e7),
                height: 40,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(18),
                                child: Image.network("https://picsum.photos/18/18"),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 6),
                                child: Text(
                                  '비트코인',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    height: 1,
                                  ),
                                ),
                              )
                            ],
                          ),
                          const Text(
                            '0.00001 BTC',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              height: 1,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
