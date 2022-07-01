import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/presentation/components/mixin/base_view_mixin.dart';

class VerificationMobileController extends GetxController with BaseViewMixin {
  final RxString userMobileNumber = ''.obs;
  RxBool get isMobileNumberValid {
    return (userMobileNumber.value.isNotEmpty && userMobileNumber.value.length == 11).obs;
  }

  final RxString telecom = ''.obs;
  RxBool get isTelecomValid {
    return telecom.value.isNotEmpty.obs;
  }

  RxBool get isFormValid {
    return (isMobileNumberValid.value && isTelecomValid.value).obs;
  }

  late Worker _rxWorker;
  late Timer _timer;

  @override
  void onInit() {
    _rxWorker = streamEvent();

    super.onInit();
  }

  @override
  void onClose() {
    _rxWorker.dispose();

    super.onClose();
  }

  Worker streamEvent() {
    return everAll([userMobileNumber, telecom], (_) {
      if (isFormValid.value) {
        submitForm();
      }
    });
  }

  void updateMobileNumber(String mobileNumber) {
    userMobileNumber.value = mobileNumber;
  }

  void updateTelecom(String telecom) {
    Get.back();
    this.telecom.value = telecom;
  }

  void submitForm() {
    showError();
    _timer = Timer(Duration(seconds: 3), () {
      Get.back();
      Get.toNamed(Routes.verificationCertCode);
    });
  }

  void showError() {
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
                const Text(
                  '잘못된 개인정보 입니다.\n입력하신 정보가 맞는지 확인해주세요.',
                  textAlign: TextAlign.center,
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
                _timer.cancel();
                Get.offAllNamed(Routes.verificationName);
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: const BorderSide(
                  color: Color(0xffe7e7e7),
                  width: 1,
                ),
              ),
              textColor: const Color(0xffE80000),
              child: const Text(
                '확인',
                style: TextStyle(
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
