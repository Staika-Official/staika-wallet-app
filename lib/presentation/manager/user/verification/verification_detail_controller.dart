import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:rxdart/rxdart.dart' as RX;
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/data/models/verification_user_model.dart';

class VerificationDetailController extends GetxController {
  final RxString userBirthday = ''.obs;
  final Rx<Gender> userGender = Gender.none.obs;
  RxBool isValidNext = false.obs;

  TextEditingController textEditingController = TextEditingController();
  late VerificationUserModel _model;


  @override
  void onInit() {
    super.onInit();

    isValidNext.bindStream(RX.CombineLatestStream.combine2<Gender, String, bool>(
        userGender.stream,
        userBirthday.stream,
        (gender, birthDay) => (gender != Gender.none) && (userBirthday.value.length == 8)
    ));

    _model = Get.arguments['model'];
    userBirthday.value = _model.birthday.isNotEmpty ? _model.birthday.replaceAll('-', '') : '';
    textEditingController.text = userBirthday.value;
    if(_model.gender.isNotEmpty) {
      userGender.value = Gender.values.where((element) => element.genderValue == _model.gender).first;
    }
  }

  void updateBirthday(String dob) {
    userBirthday.value = dob;
  }

  void updateGender(Gender gender) {
    userGender.value = gender;
  }

  void next(){
    final DateTime dateTime = DateTime.parse(userBirthday.value);
    _model.birthday = DateFormat('yyyy-MM-dd').format(dateTime);
    _model.gender = userGender.value.genderValue;
    Get.toNamed(Routes.verificationMobile, arguments: { 'model' : _model });
  }
}
