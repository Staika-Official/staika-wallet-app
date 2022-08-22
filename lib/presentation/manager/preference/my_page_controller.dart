import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;
import 'package:image_picker/image_picker.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/member_update_model.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/domain/entity/member_user_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/member_usecase.dart';
import 'package:staika_app/presentation/components/mixin/base_view_mixin.dart';
import 'package:staika_app/presentation/components/mixin/keyboard_visibility_mixin.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class MyPageController extends BaseGetXController with KeyboardVisibilityMixin, BaseViewMixin {
  final ImagePicker _picker = ImagePicker();
  final MemberUseCase _memberUseCase = MemberUseCase();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();
  final Rx<MemberUserModel> user = Rx(MemberUserModel(id: -1));
  final Rx<XFile?> pickedImage = Rx(null);
  final RxString address = ''.obs;
  final int maxNickNameLength = 20;
  final RxBool isEditMode = false.obs;
  final RxBool isKeyboardVisible = false.obs;
  late OnEventMemberUserModel _eventMemberUserModel;

  RxList<String> get providerList {
    return user.value.provider.split(',').obs;
  }

  @override
  List<BaseUseCase> creationUseCase() {
    return [_memberUseCase];
  }

  @override
  void onInit() async {
    super.onInit();
    registerKeyboardSubscription(initKeyboardVisibilityListener(isKeyboardVisible));
    _eventMemberUserModel = OnEventMemberUserModel(user);
    getMemberInfo();
    address.value = (await _localSaveUseCase.loadPublicKey())!;
  }

  @override
  void onClose() {
    _eventMemberUserModel.unregisterListener();
    super.onClose();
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

  void getMemberInfo() {
    _memberUseCase.getMemberUserInfo().then((value) => user.value = value, onError: (error) => sendErrorMessage(error));
  }

  void pickImage() async {
    pickedImage.value = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 50,
    );
  }

  void copyWalletAddress() {
    Clipboard.setData(ClipboardData(text: address.value));
  }

  void updateMemberInfo() async {
    if (user.value.nickname.length < 3) {
      showSnackbar(contentText: '닉네임은 3글자 이상 입력해 주세요.');
      return;
    }

    if (user.value.nickname.length > 20) {
      showSnackbar(contentText: '20글자 이하로 입력해 주세요.');
      return;
    }

    MemberUpdateModel updateUserModel = MemberUpdateModel(id: user.value.id);

    if (pickedImage.value != null) {
      await postProfileImage();
      updateUserModel.profileImageUrl = user.value.profileImageUrl;
      await Future.delayed(const Duration(seconds: 1));
    }

    if ((user.value.email != user.value.nickname) || pickedImage.value != null) {
      if (user.value.email != user.value.nickname) {
        updateUserModel.nickname = user.value.nickname;
      }
      final MemberUserEntity updatedUser = await _memberUseCase.updateMemberInfo(updateUserModel, errFunc: (errMsg) {
        showSnackbar(contentText: errMsg);
        return;
      });
      RxEventBus.getInstance().postEvent(MemberUserModel.fromJson(updatedUser.toJson()));
    }
    toggleEditMode();
  }

  Future<void> postProfileImage() async {
    dio.MultipartFile profileImage = await dio.MultipartFile.fromFile(pickedImage.value!.path);
    dio.FormData formData = dio.FormData.fromMap({
      'profileImage': profileImage,
    });
    final MemberUserEntity profileImageEntity = await _memberUseCase.postProfileImage(user.value, formData);
    user.update((user) {
      user!.profileImageUrl = profileImageEntity.profileImageUrl;
    });
  }

  String getSocialIcon(String provider) {
    String iconPath = '';
    switch (provider) {
      case 'KAKAO':
        iconPath = 'assets/images/icons/icon_kakao.svg';
        break;
      case 'GOOGLE':
        iconPath = 'assets/images/icons/icon_google.svg';
        break;
      case 'APPLE':
        iconPath = 'assets/images/icons/icon_apple.svg';
        break;
    }
    return iconPath;
  }
}
