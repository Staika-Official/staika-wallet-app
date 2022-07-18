import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/member_usecase.dart';
import 'package:staika_app/presentation/components/mixin/keyboard_visibility_mixin.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class MyPageController extends BaseGetXController with KeyboardVisibilityMixin {
  final ImagePicker _picker = ImagePicker();
  final MemberUseCase _memberUseCase = MemberUseCase();
  final Rx<MemberUserModel> user = MemberUserModel(id: -1).obs;
  final Rx<XFile?> pickedImage = Rx(XFile(''));
  final RxString displayNickname = ''.obs;
  final RxString address = ''.obs;
  final int maxNickNameLength = 20;
  final RxBool isEditMode = false.obs;
  final RxBool isKeyboardVisible = false.obs;

  RxList<String> get providerList {
    return user.value.provider.split(',').obs;
  }

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_memberUseCase);
  }

  @override
  void onInit() async {
    super.onInit();
    keyboardSubscription = initKeyboardVisibilityListener(isKeyboardVisible);
    getMemberInfo();
    displayNickname.value = await _memberUseCase.nickname;
  }

  void toggleEditMode({TextEditingController? textController}) {
    textController?.text = user.value.nickname;
    isEditMode.value = !isEditMode.value;
  }

  void updateNickName(nickname) {
    user.update((user) {
      user!.nickname = nickname;
    });
  }

  void getMemberInfo() async {
    user.value = await _memberUseCase.getMemberUserInfo();
  }

  void pickImage() async {
    pickedImage.value = await _picker.pickImage(source: ImageSource.gallery);
  }
}
