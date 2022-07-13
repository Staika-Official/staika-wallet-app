import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/member_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class MyPageController extends BaseGetXController {
  final MemberUseCase _memberUseCase = MemberUseCase();
  late final Rx<MemberUserModel> user = MemberUserModel(id: -1).obs;
  final RxString address = ''.obs;
  final int maxNickNameLength = 20;
  final RxBool isEditMode = false.obs;
  final RxBool isKeyboardVisible = false.obs;
  late final StreamSubscription<bool> keyboardSubscription;

  RxList<String> get providerList {
    return user.value.provider.split(',').obs;
  }

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_memberUseCase);
  }

  @override
  void onInit() {
    KeyboardVisibilityController keyboardController = KeyboardVisibilityController();
    keyboardSubscription = keyboardController.onChange.listen((bool visible) {
      isKeyboardVisible.value = visible;
    });
    getMemberInfo();
    super.onInit();
  }

  @override
  void onClose() {
    keyboardSubscription.cancel();
    super.onClose();
  }

  void toggleEditMode({TextEditingController? textController}) {
    textController!.text = user.value.nickname;
    isEditMode.value = !isEditMode.value;
  }

  void updateNickName(nickname) {
    user.update((user) {
      user!.nickname = nickname;
    });
  }

  Future<void> getMemberInfo() async {
    user.value = await _memberUseCase.getMemberUserInfo();
  }
}
