import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/data/models/member_update_model.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/member_usecase.dart';
import 'package:staika_app/presentation/components/mixin/keyboard_visibility_mixin.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class MyPageEditController extends BaseGetXController with KeyboardVisibilityMixin implements OnEventListener<MemberUserModel> {
  final ImagePicker _picker = ImagePicker();
  final Rx<XFile?> pickedImage = Rx(null);
  final Rx<MemberUserModel> user = Rx(MemberUserModel(id: -1));
  final RxBool isKeyboardVisible = false.obs;
  final MemberUseCase _memberUseCase = MemberUseCase();
  final TextEditingController nicknameController = TextEditingController();
  bool _isModified = false;

  @override
  List<BaseUseCase> creationUseCase() {
    return [_memberUseCase];
  }

  @override
  void onInit() async {
    super.onInit();
    registerKeyboardSubscription(initKeyboardVisibilityListener(isKeyboardVisible));
    RxEventBus.getInstance().oneEventRegisterListener(this);
  }

  @override
  void onClose() {
    nicknameController.dispose();
    super.onClose();
  }

  void pickImage(Function(String msg) noImageCallback) async {
    try {
      XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxHeight: 1080,
        maxWidth: 1920,
        imageQuality: 100,
      );

      if (image == null) {
        noImageCallback(Lang.current.no_photo_picked);
        return;
      }

      Uint8List size = await image.readAsBytes();
      double mb = size.lengthInBytes / (1024 * 1024);
      if (mb > 2) {
        sendErrorMessage(Lang.current.exceeded_file_size);
        return;
      }

      pickedImage.value = image;
    } catch (e) {
      if (e is PlatformException && e.code == 'photo_access_denied') {
        sendErrorMessage(Lang.current.allow_photo_access, type: ErrorViewType.normal, title: Lang.current.photo_access);
      }
    }
  }

  void updateNickName(nickname) {
    user.update((user) {
      _isModified = true;
      user!.nickname = nickname;
    });
  }

  void _uploadImage(Function(String msg) errorFunc) {
    File file = File(pickedImage.value!.path);
    _memberUseCase.postProfileImage(user.value, file).then((value) {
      user.value.profileImageUrl = value.profileImageUrl;
      _updateMember(errorFunc);
    }, onError: (error) => sendErrorMessage(error));
  }

  void _updateMember(Function(String msg) errorFunc) {
    MemberUpdateModel updateUserModel = MemberUpdateModel.fromJson(user.value.toJson());

    if (user.value.nickname.length < 3) {
      errorFunc(Lang.current.more_char);
    } else {
      updateUserModel.nickname = user.value.nickname;
      _memberUseCase.updateMemberInfo(updateUserModel).then((value) {
        RxEventBus.getInstance().postEvent(MemberUserModel.fromJson(value.toJson()));
        Get.back();
      }, onError: (errMsg) => errorFunc(errMsg));
    }
  }

  void updateMemberInfo(Function(String msg) errorFunc) async {
    if (user.value.nickname.length < 3) {
      errorFunc(Lang.current.nickname_more_char);
      return;
    }

    if (pickedImage.value != null) {
      _uploadImage(errorFunc);
    } else if (_isModified) {
      _updateMember(errorFunc);
    } else {
      Get.back();
    }
  }

  @override
  void onEvent(MemberUserModel e) {
    user.value = e;
    nicknameController.text = user.value.nickname == '' || user.value.nickname == user.value.email ? user.value.email.substring(0, user.value.email.indexOf('@')) : user.value.nickname;
  }
}
