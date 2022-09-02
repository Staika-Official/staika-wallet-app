import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/data/models/verification_user_model.dart';

class VerificationDetailController extends GetxController {
  String _userBirthday = '';
  final Rx<Gender> userGender = Gender.none.obs;

  TextEditingController textEditingController = TextEditingController();

  RxBool isValidNext = false.obs;

  late VerificationUserModel _model;


  @override
  void onInit() {
    super.onInit();

    _model = Get.arguments['model'];
    _userBirthday = _model.birthday > 0 ? _model.birthday.toString() : '';
    textEditingController.text = _userBirthday;
    if(_model.gender.isNotEmpty) {
      userGender.value = Gender.values.where((element) => element.genderValue == _model.gender).first;
      _update();
    }
  }

  void updateBirthday(String dob) {
    _userBirthday = dob;
    _update();
  }

  void _update(){
    isValidNext.value = (_userBirthday.length == 8) && (userGender.value != Gender.none);
  }

  void updateGender(Gender gender) {
    userGender.value = gender;
    _update();
  }

  void next(){
    _model.birthday = int.parse(_userBirthday);
    _model.gender = userGender.value.genderValue;
    Get.toNamed(Routes.verificationMobile, arguments: { 'model' : _model });
  }
}
