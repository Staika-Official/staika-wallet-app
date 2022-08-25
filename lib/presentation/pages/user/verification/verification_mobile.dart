import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/base_view.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/user/verification/verification_mobile_controller.dart';
import 'package:staika_app/presentation/components/page_header_title.dart';

class VerificationMobile extends BaseViewWidget<VerificationMobileController> {
  VerificationMobile({Key? key}) : super(key: key, controller: VerificationMobileController());

  final List<String> telecomList = [
    'SKT',
    'KT',
    'LG U+',
    'SKT 알뜰폰',
    'KT 알뜰폰',
    'LG U+ 알뜰폰',
  ];

  List<Widget> renderTelecomList() {
    return telecomList
        .map(
          (telecom) => SizedBox(
            width: double.infinity,
            child: MaterialButton(
              padding: const EdgeInsets.all(20),
              textColor: const Color(0xff7b7b7b),
              onPressed: () => controller!.updateTelecom(telecom),
              child: Text(
                telecom,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
            ),
          ),
        )
        .toList();
  }

  void showTelecomList() {
    showBottom(
      height: null,
      isScrollControlled: false,
      contentsWidget: Column(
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
          const Padding(
            padding: EdgeInsets.only(bottom: 20),
            child: Text(
              '통신사 선택',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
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
    );
  }

  @override
  Widget buildChildWidget(VerificationMobileController? controller) {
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
                    '전화번호',
                    style: TextStyle(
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
                      Container(
                        width: 120,
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 16),
                        child: GestureDetector(
                          key: const Key(TestNameKey.MobileButton),
                          onTap: showTelecomList,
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
                                    return controller!.telecom.value.isNotEmpty
                                        ? Text(
                                            controller.telecom.value,
                                            style: const TextStyle(
                                              color: Colors.black,
                                              fontSize: 20,
                                              fontWeight: FontWeight.w500,
                                              height: 1,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          )
                                        : const Text(
                                            '통신사',
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 20,
                                              fontWeight: FontWeight.w500,
                                              height: 1,
                                            ),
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
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: '-없이 입력',
                            hintStyle: TextStyle(
                              color: Color(0xffcfcfcf),
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              height: 1,
                              letterSpacing: -0.5,
                            ),
                            contentPadding: EdgeInsets.symmetric(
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
      ],
    );
  }
}
