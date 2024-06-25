import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/domain/use_cases/creation_wallet_password_usecase.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/join/creation_wallet_password_controller.dart';

class CreationWalletPassword extends BaseViewWidget<CreationWalletPasswordController> {
  CreationWalletPassword({Key? key}) : super(key: key, controller: CreationWalletPasswordController(), resizeToAvoidBottomInset: true);

  @override
  bool setIsLeadingShow({bool isLeadingShow = true}) {
    if (Get.previousRoute.isEmpty) {
      return false;
    }
    return Get.previousRoute != Get.currentRoute;
  }

  @override
  Widget buildChildWidget(CreationWalletPasswordController? controller) {
    controller!.addStreamSubscription('isOneTime', controller.isOneTime.listen((p0) {
      if (p0) {
        showOneTimeBottom2();
      }
    }));
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(getContext()).size.height,
      ),
      child: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  top: 10,
                  left: 20,
                  right: 20,
                ),
                child: RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.8,
                      fontSize: 22,
                      height: 30 / 22,
                    ),
                    children: [
                      TextSpan(
                        text: '${Lang.current.register_password_for_safety.split('\n')[0]}\n',
                      ),
                      TextSpan(
                        text: Lang.current.register_password_for_safety.split('\n')[1],
                        style: const TextStyle(color: Color(0xFFF97330)),
                      ),
                      TextSpan(
                        text: ' ${Lang.current.register_password_for_safety.split('\n')[2]}',
                      ),
                    ],
                  ),
                ),
              ),
              Flexible(
                flex: MediaQuery.of(getContext()).size.height > 700 ? 1 : 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: const Color(0xffe7e7e7),
                            style: BorderStyle.solid,
                            width: 2,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                cursorColor: Colors.black,
                                key: const Key(TestNameKey.pwInput),
                                obscureText: true,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 15),
                                  hintText: Lang.current.transfer_password,
                                  hintStyle: const TextStyle(
                                    color: Color(0xffcfcfcf),
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    height: 1,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                                onChanged: (password) => controller.updatePassword(password),
                              ),
                            ),
                            Obx(() => validatePassword(controller.passwordFormStatus.value)),
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: const Color(0xffe7e7e7),
                            style: BorderStyle.solid,
                            width: 2,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                cursorColor: Colors.black,
                                key: const Key(TestNameKey.pwReInput),
                                obscureText: true,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 15),
                                  hintText: Lang.current.confirm_transfer_password,
                                  hintStyle: const TextStyle(
                                    color: Color(0xffcfcfcf),
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    height: 1,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                                onChanged: (password) => controller.updatePasswordConfirm(password),
                              ),
                            ),
                            Obx(() => validatePassword(controller.confirmPasswordFormStatus.value)),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Obx(() {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SvgPicture.asset(controller.errorMsg.value.toAsset),
                              Expanded(
                                child: Text(
                                  controller.errorMsg.value.toStr,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xffa4a4a4),
                                  ),
                                ),
                              ),
                            ],
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.only(
                  left: 20,
                  right: 20,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 20,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        const SizedBox(
                          width: 24,
                          height: 24,
                          child: Image(
                            image: AssetImage("assets/images/ic_alert.png"),
                            fit: BoxFit.cover,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 4),
                            child: Text(
                              Lang.current.confirm_password_before_create,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xfff97330),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Text(
                        '\u22C5 ${Lang.current.staika_wallet_decentralised_password_not_saved.split('\n')[0]}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        '\u22C5 ${Lang.current.staika_wallet_decentralised_password_not_saved.split('\n')[1]}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        '\u22C5 ${Lang.current.staika_wallet_decentralised_password_not_saved.split('\n')[2]}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        '\u22C5 ${Lang.current.staika_wallet_decentralised_password_not_saved.split('\n')[3]}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: const Color(0xffe7e7e7),
                          style: BorderStyle.solid,
                          width: 2,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              cursorColor: Colors.black,
                              obscureText: false,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(horizontal: 15),
                                hintText: Lang.current.confirmed.toLowerCase(),
                                hintStyle: const TextStyle(
                                  color: Color(0xffcfcfcf),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  height: 1,
                                  letterSpacing: -0.5,
                                ),
                              ),
                              onChanged: (confirmation) => controller.updateConfirmation(confirmation),
                            ),
                          ),
                          Obx(
                            () => controller.hasConfirmed.value
                                ? Padding(
                                    padding: const EdgeInsets.only(right: 15),
                                    child: confirmedSVG(),
                                  )
                                : const SizedBox(),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 12, left: 5),
                      child: Text(
                        Lang.current.please_enter_confirmed,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              // Padding(
              //   padding: const EdgeInsets.only(
              //     bottom: 30,
              //     left: 20,
              //     right: 20,
              //   ),
              //   child: Obx(() {
              //     return GestureDetector(
              //       onTap: () => controller.toggleWarningCheckbox(),
              //       child: Row(
              //         children: [
              //           Container(
              //             width: 26,
              //             height: 26,
              //             padding: const EdgeInsets.all(6),
              //             decoration: BoxDecoration(
              //               color: controller.hasCheckedWarning.value ? const Color(0xfff97330) : const Color(0xffdadde4),
              //               borderRadius: BorderRadius.circular(100),
              //             ),
              //             child: Center(
              //               child: SvgPicture.asset(
              //                 'assets/images/icons/icon_check_white.svg',
              //               ),
              //             ),
              //           ),
              //           Padding(
              //             padding: const EdgeInsets.only(left: 12.0),
              //             child: Text(
              //               Lang.current.confirmed_content,
              //               style: const TextStyle(
              //                 color: Color(0xFFA3A3A3),
              //                 fontWeight: FontWeight.w500,
              //                 fontSize: 16,
              //                 height: 1,
              //               ),
              //             ),
              //           ),
              //         ],
              //       ),
              //     );
              //   }),
              // ),
              // Padding(
              //   padding: const EdgeInsets.only(
              //     bottom: 10,
              //     left: 20,
              //     right: 20,
              //   ),
              //   child: RichText(
              //     textAlign: TextAlign.center,
              //     text: TextSpan(
              //       style: const TextStyle(
              //         color: Color(0xFFA3A3A3),
              //         fontWeight: FontWeight.w500,
              //         letterSpacing: -0.5,
              //         fontSize: 12,
              //         height: 20 / 12,
              //       ),
              //       children: [
              //         TextSpan(
              //           text: '${Lang.current.staika_wallet_decentralised_password_not_saved.split('\n')[0]} ',
              //         ),
              //         TextSpan(
              //           text: Lang.current.staika_wallet_decentralised_password_not_saved.split('\n')[1],
              //           style: const TextStyle(
              //             fontWeight: FontWeight.w600,
              //             color: Color(0xFF7B7B7B),
              //           ),
              //         ),
              //         TextSpan(
              //           text: '${Lang.current.staika_wallet_decentralised_password_not_saved.split('\n')[2]} ',
              //         ),
              //         TextSpan(
              //           text: Lang.current.staika_wallet_decentralised_password_not_saved.split('\n')[3],
              //           style: const TextStyle(
              //             fontWeight: FontWeight.w600,
              //             color: Color(0xFF7B7B7B),
              //           ),
              //         ),
              //         TextSpan(
              //           text: '${Lang.current.staika_wallet_decentralised_password_not_saved.split('\n')[4]} ',
              //         ),
              //         TextSpan(
              //           text: Lang.current.staika_wallet_decentralised_password_not_saved.split('\n')[5],
              //           style: const TextStyle(
              //             fontWeight: FontWeight.w600,
              //             color: Color(0xFF7B7B7B),
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                width: double.infinity,
                child: Obx(() {
                  return MaterialButton(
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
                    onPressed: controller.isEnableNext.value && controller.hasConfirmed.value ? () => {controller.nextStep()} : null,
                    child: Text(
                      Lang.current.confirm,
                      style: TextStyle(
                        color: controller.isEnableNext.value && controller.hasConfirmed.value ? Colors.white : const Color(0xFF737373),
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showOneTimeBottom2() {
    Get.bottomSheet(
      isScrollControlled: true,
      Container(
        height: 465,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          children: <Widget>[
            Expanded(
              child: Column(
                children: <Widget>[
                  Container(
                    margin: const EdgeInsets.only(top: 70, bottom: 30),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    width: 60,
                    height: 60,
                    clipBehavior: Clip.antiAlias,
                    child: const Image(
                      image: AssetImage("assets/images/ic_alert.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  Text(
                    Lang.current.please_check,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 22,
                      height: 1,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 20, bottom: 70, left: 20, right: 20),
                    child: Text(
                      Lang.current.password_not_stored,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        height: 24 / 16,
                        color: Color(0xff7b7b7b),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 60,
              width: double.infinity,
              margin: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 35.0),
              child: ElevatedButton(
                key: const Key(TestNameKey.certifiedButton),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
                onPressed: () => Get.back(),
                child: Text(Lang.current.confirmed),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget validatePassword(FormStatus status) {
    return Visibility(
      visible: status != FormStatus.empty,
      child: Padding(
        padding: const EdgeInsets.only(right: 15),
        child: status == FormStatus.insufficient ? failedSVG() : confirmedSVG(),
      ),
    );
  }

  Widget confirmedSVG() {
    return SvgPicture.asset('assets/images/icons/icon_password_text_confirmed.svg');
  }

  Widget failedSVG() {
    return SvgPicture.asset('assets/images/icons/icon_password_text_failed.svg');
  }
}
