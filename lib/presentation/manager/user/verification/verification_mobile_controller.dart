import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/constants/test_name.dart';
import 'package:staika_app/data/models/verification_sms_model.dart';
import 'package:staika_app/data/models/verification_user_model.dart';
import 'package:staika_app/domain/entity/identity_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/verification_mobile_usecase.dart';
import 'package:staika_app/presentation/components/mixin/base_view_mixin.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class VerificationMobileController extends BaseGetXController {
  String _userMobileNumber = '';
  Rxn<MobileCompany> mobileCompany = Rxn();
  final RxBool isFormValid = false.obs;
  get userMobileNumber => _userMobileNumber.obs;
  TextEditingController textEditingController = TextEditingController();

  final VerificationMobileUseCase _useCase = VerificationMobileUseCase();

  late VerificationUserModel _model;

  @override
  List<BaseUseCase> creationUseCase() {
    return [_useCase];
  }

  @override
  void onInit() {
    super.onInit();

    _model = Get.arguments['model'];

    _userMobileNumber = _model.mobileNumber;
    textEditingController.text = _userMobileNumber;
    if (_model.mobileCompany.isNotEmpty) {
      mobileCompany.value = MobileCompany.values.where((element) => element.mobileCompanyName == _model.mobileCompany).first;
      _update();
    }
  }

  void updateMobileNumber(String mobileNumber) {
    _userMobileNumber = mobileNumber;
    _update();
  }

  void _update(){
    isFormValid.value = (_userMobileNumber.length == 11) && (mobileCompany.value != null);
  }

  void updateTelecom(MobileCompany mobileCompany) {
    this.mobileCompany.value = mobileCompany;
    _update();
    Get.back();
  }

  sendIdentityCode(invalidInformationCallback){
    _model.mobileCompany = mobileCompany.value!.mobileCompanyName;
    _model.mobileNumber = _userMobileNumber;

    _useCase.sendIdentityCode(_model).then((value){
      print('success : $value');
    }, onError: (err) {
      // fixme api 동작 후 해제 및 변경
      // sendErrorMessage(err);
      if(_userMobileNumber == '11111111111'){
        invalidInformationCallback();
      }else {
        Get.toNamed(Routes.verificationCertCode, arguments: { 'requestId': 1, 'model': _model});
      }
    });
  }

  /*void showError() {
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
  }*/
}
