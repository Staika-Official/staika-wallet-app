import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/domain/entity/member_user_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/member_usecase.dart';
import 'package:staika_app/presentation/components/mixin/keyboard_visibility_mixin.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class MyPageController extends BaseGetXController with KeyboardVisibilityMixin {
  final ImagePicker _picker = ImagePicker();
  final MemberUseCase _memberUseCase = MemberUseCase();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();
  final Rx<MemberUserModel> user = Rx(MemberUserModel(id: -1));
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
    address.value = (await _localSaveUseCase.loadPublicKey())!;
  }

  @override
  void onReady() async {
    super.onReady();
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
    _picker.pickImage(source: ImageSource.gallery).then((value) {
      pickedImage.value = value;
      postProfileImage();
    },onError: (error) {
      print(error.toString());
    });
    // pickedImage.value = await _picker.pickImage(source: ImageSource.gallery);
    // if (pickedImage.value != null) {
    //   postProfileImage();
    // }
  }

  void copyWalletAddress() {
    Clipboard.setData(ClipboardData(text: address.value));
  }

  void updateMemberInfo() async {
    toggleEditMode();
    // if (pickedImage.value!.path.isNotEmpty) {
    //   await postProfileImage();
    // }
    if (displayNickname.value != user.value.nickname || pickedImage.value!.path.isNotEmpty) {
      final MemberUserEntity updatedUser = await _memberUseCase.updateMemberInfo(user.value);
      user.value = MemberUserModel.fromJson(updatedUser.toJson());
      displayNickname.value = user.value.nickname;
    }
  }

  Future<void> postProfileImage() async {

    // dio.MultipartFile profileImage = await dio.MultipartFile.fromFile(pickedImage.value!.path);
    // dio.FormData formData = dio.FormData.fromMap({
    //   'profileImage': profileImage,
    // });

    final MemberUserEntity profileImageEntity = await _memberUseCase.postProfileImage(user.value, File(pickedImage.value!.path));
    user.update((user) {
      user!.profileImageUrl = profileImageEntity.profileImageUrl;
    });
  }
}
