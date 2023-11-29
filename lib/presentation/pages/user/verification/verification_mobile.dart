import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/verification/verification_mobile_controller.dart';

class VerificationMobile extends BaseViewWidget<VerificationMobileController> {
  VerificationMobile({Key? key}) : super(key: key, controller: VerificationMobileController());

  List<Widget> renderTelecomList() {
    return MobileCompany.values.map((telecom) {
      return SizedBox(
        width: double.infinity,
        child: MaterialButton(
          padding: const EdgeInsets.all(20),
          textColor: const Color(0xff7b7b7b),
          onPressed: () => controller!.updateTelecom(telecom),
          child: Text(
            telecom.mobileCompanyName,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              height: 1,
            ),
          ),
        ),
      );
    }).toList();
  }

  void showTelecomList() {
    showModalBottomSheet(
        context: getContext(),
        backgroundColor: Colors.transparent,
        builder: (_) {
          return FractionallySizedBox(
            heightFactor: 1.2,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                color: Colors.white,
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 12, bottom: 32),
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xffd9d9d9),
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Text(
                      Lang.current.select_carrier,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: Column(
                        children: [
                          ...renderTelecomList(),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        });
  }

  @override
  Widget buildChildWidget(VerificationMobileController? controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeaderTitle(Lang.current.verification_detail_title),
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      Lang.current.phone_number,
                      style: const TextStyle(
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
                        GestureDetector(
                          key: const Key(TestNameKey.mobileButton),
                          behavior: HitTestBehavior.translucent,
                          onTap: showTelecomList,
                          child: Container(
                            width: 120,
                            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Expanded(
                                  child: ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      minWidth: 70,
                                    ),
                                    child: Obx(() {
                                      return controller!.mobileCompany.value == null
                                          ? AutoSizeText(
                                              Lang.current.carrier,
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 20,
                                                fontWeight: FontWeight.w500,
                                                height: 1,
                                              ),
                                            )
                                          : AutoSizeText(
                                              controller.mobileCompany.value!.mobileCompanyName,
                                              maxLines: 1,
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 20,
                                                fontWeight: FontWeight.w500,
                                                height: 1,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            );
                                    }),
                                  ),
                                ),
                                SvgPicture.asset('assets/images/icons/icon_chevron_down_grey.svg'),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: TextField(
                            key: const Key(TestNameKey.input),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: Lang.current.enter_without_hyphenes,
                              hintStyle: const TextStyle(
                                color: Color(0xffcfcfcf),
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                                height: 1,
                                letterSpacing: -0.5,
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 18,
                              ),
                              counterText: "",
                            ),
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              height: 1,
                            ),
                            cursorColor: Colors.black,
                            onChanged: (mobileNumber) => controller!.updateMobileNumber(mobileNumber),
                            controller: controller!.textEditingController,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            maxLength: 11,
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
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
              onPressed: controller.isFormValid.isTrue
                  ? () {
                      FocusScope.of(getContext()).requestFocus(FocusNode());
                      controller.sendIdentityCode(showInvalidInformationBS);
                    }
                  : null,
              child: Text(
                Lang.current.send_verification_code,
                style: TextStyle(
                  color: controller.isFormValid.isTrue ? Colors.white : const Color(0xff737373),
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

  void showInvalidInformationBS(String msg) {
    showBottom(
      height: 280,
      isScrollControlled: false,
      contentsWidget: Column(
        children: [
          Expanded(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(
                    top: 32,
                    bottom: 28,
                  ),
                  child: SvgPicture.asset('assets/images/icons/icon_warning.svg'),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Text(
                    msg,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                    ),
                  ),
                )
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
            ),
            child: MaterialButton(
              height: 60,
              key: const Key(TestNameKey.certifiedButton),
              onPressed: () {
                Get.until((route) => Get.currentRoute == Routes.verificationName);
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: const BorderSide(
                  color: Color(0xffe7e7e7),
                  width: 1,
                ),
              ),
              textColor: const Color(0xffE80000),
              child: Text(
                Lang.current.confirm,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
