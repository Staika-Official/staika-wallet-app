import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/data/models/verification_user_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/verification_mobile_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class VerificationMobileController extends BaseGetXController {
  final Rxn<MobileCompany> mobileCompany = Rxn();
  final RxString userMobileNumber = ''.obs;
  final RxBool isFormValid = false.obs;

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

    isFormValid.bindStream(CombineLatestStream.combine2<MobileCompany?, String, bool>(
      mobileCompany.stream,
      userMobileNumber.stream,
      (mobileCompany, number) => (userMobileNumber.value.length == 11) && (mobileCompany != null)
    ));

    userMobileNumber.value = _model.mobileNumber;
    textEditingController.text = userMobileNumber.value;
    if (_model.mobileCompany.isNotEmpty) {
      mobileCompany.value = MobileCompany.values.where((element) => element.mobileCompanyName == _model.mobileCompany).first;
    }
  }

  void updateMobileNumber(String mobileNumber) {
    userMobileNumber.value = mobileNumber;
  }

  void updateTelecom(MobileCompany mobileCompany) {
    this.mobileCompany.value = mobileCompany;
    Get.back();
  }

  sendIdentityCode(invalidInformationCallback){
    _model.mobileCompany = mobileCompany.value!.mobileCompanyName;
    _model.mobileNumber = userMobileNumber.value;

    _useCase.sendIdentityCode(_model).then((value){
      print('success : $value');
    }, onError: (err) {
      // fixme api 동작 후 해제 및 변경
      // sendErrorMessage(err);
      if(userMobileNumber.value == '11111111111'){
        invalidInformationCallback();
      }else {
        Get.toNamed(Routes.verificationCertCode, arguments: { 'requestId': 1, 'model': _model});
      }
    });
  }
}
