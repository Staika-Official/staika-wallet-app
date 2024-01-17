import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart' as rx;
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/data/models/verification_user_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class VerificationDetailController extends BaseGetXController {
  final RxString _userBirthday = ''.obs;
  final Rx<Gender> userGender = Gender.none.obs;
  RxBool isValidNext = false.obs;

  TextEditingController textEditingController = TextEditingController();
  late VerificationUserModel _model;

  @override
  void onInit() {
    super.onInit();

    isValidNext
        .bindStream(rx.CombineLatestStream.combine2<Gender, String, bool>(userGender.stream, _userBirthday.stream, (gender, birthDay) => (gender != Gender.none) && (_userBirthday.value.length == 8)));

    _model = Get.arguments['model'];
    _userBirthday.value = _model.birthday.isNotEmpty ? _model.birthday.replaceAll('-', '') : '';
    textEditingController.text = _userBirthday.value;
    if (_model.gender.isNotEmpty) {
      userGender.value = Gender.values.where((element) => element.genderValue == _model.gender).first;
    }
  }

  void updateBirthday(String dob) {
    _userBirthday.value = dob;
  }

  void updateGender(Gender gender) {
    userGender.value = gender;
  }

  bool checkIsFourteenUnderUser(String birthday) {
    DateTime currentDate = DateTime.now();
    DateTime birthDate = DateTime(int.parse(birthday.substring(0, 4)), int.parse(birthday.substring(4, 6)), int.parse(birthday.substring(6, 8)));
    int age = currentDate.year - birthDate.year;
    bool hasBirthdayOccurred = currentDate.isAfter(DateTime(currentDate.year, birthDate.month, birthDate.day));
    bool isUnder14 = age < 14 || (age == 14 && !hasBirthdayOccurred);
    return isUnder14;
  }

  void next() {
    // RegExp regExp = RegExp(r'[12]\d{3}-(0[1-9]|1[0-2])-(0[1-9]|[12]\d|3[01])');
    if (!checkIsFourteenUnderUser(_userBirthday.value)) {
      final String birth = _userBirthday.value;
      _model.birthday = '${birth.substring(0, 4)}-${birth.substring(4, 6)}-${birth.substring(6, 8)}';
      _model.gender = userGender.value.genderValue;
      Get.toNamed(Routes.verificationMobile, arguments: {'model': _model});
    } else {
      sendErrorMessage(Lang.current.under_14_not_allowed, onConfirm: () => Get.until((route) => [Routes.preferences, Routes.coinDetail].any((route) => route == Get.currentRoute)));
    }
  }

  @override
  List<BaseUseCase> creationUseCase() {
    return [];
  }
}
