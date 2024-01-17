import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/board_post_model.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/withdraw_account_controller.dart';

class WithdrawConfirm extends StatelessWidget {
  final WithdrawAccountController controller;

  const WithdrawConfirm({Key? key, required this.controller}) : super(key: key);

  List<Widget> renderWithdrawInfoList() {
    return controller.withdrawInfoList.value
        .map((withdrawInfo) => WithdrawInfoListItem(
              term: withdrawInfo,
              controller: controller,
              isChecked: withdrawInfo.isChecked,
              withdrawText: withdrawInfo.content,
            ))
        .toList();
  }

  void showConfirmation() {
    Get.bottomSheet(
      isDismissible: false,
      Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(36.0),
                child: Text(
                  Lang.current.agree_to_withdraw,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    height: 1,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15, bottom: 20),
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
                        onPressed: () => controller.withdrawAccount(),
                        child: Text(
                          Lang.current.yes,
                          style: const TextStyle(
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
                        child: Text(
                          Lang.current.no,
                          style: const TextStyle(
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
        PageHeaderTitle(Lang.current.all_benefits_disappear),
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
                          Padding(
                            padding: const EdgeInsets.only(left: 6),
                            child: Text(
                              Lang.current.check_before_withdraw,
                              style: const TextStyle(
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
                    return Column(
                      children: [
                        ...renderWithdrawInfoList(),
                      ],
                    );
                  }),
                ),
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
                Lang.current.confirm,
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

class WithdrawInfoListItem extends StatelessWidget {
  final WithdrawAccountController controller;
  final bool isChecked;
  final String withdrawText;
  final BoardPostsModel term;

  const WithdrawInfoListItem({
    Key? key,
    required this.term,
    required this.controller,
    required this.isChecked,
    required this.withdrawText,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => controller.checkStep(term),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(
              isChecked ? 'assets/images/icons/icon_check_theme.svg' : 'assets/images/icons/icon_check_grey.svg',
            ),
            Flexible(
              child: Padding(
                padding: const EdgeInsets.only(left: 6, top: 5, bottom: 5),
                child: Text(
                  withdrawText,
                  style: const TextStyle(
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
  }
}
