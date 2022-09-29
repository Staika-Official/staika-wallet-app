import 'dart:typed_data';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/data/models/member_update_model.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/member_usecase.dart';
import 'package:staika_app/presentation/components/mixin/keyboard_visibility_mixin.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';


class MyPageEditController extends BaseGetXController with KeyboardVisibilityMixin implements OnEventListener<MemberUserModel>{
  final ImagePicker _picker = ImagePicker();
  final Rx<XFile?> pickedImage = Rx(null);
  final Rx<MemberUserModel> user = Rx(MemberUserModel(id: -1));
  final RxBool isKeyboardVisible = false.obs;
  final MemberUseCase _memberUseCase = MemberUseCase();
  final TextEditingController nicknameController = TextEditingController();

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
    XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      maxHeight: 1080,
      maxWidth: 1920,
      imageQuality: 100,
    );

    if(image == null){
      noImageCallback('선택 된 사진이 없습니다.');
      return;
    }

    Uint8List size = await image.readAsBytes();
    double mb = size.lengthInBytes / (1024 * 1024);
    if(mb > 2){
      sendErrorMessage('해당 파일은 업로드 제한 용량을 초과하였습니다.');
      return;
    }

    pickedImage.value = image;
  }
  void updateNickName(nickname) {
    user.update((user) {
      user!.nickname = nickname;
    });
  }
  void _uploadImage() async{
    dio.MultipartFile profileImage = await dio.MultipartFile.fromFile(pickedImage.value!.path);
    dio.FormData formData = dio.FormData.fromMap({'profileImage': profileImage});
    _memberUseCase.postProfileImage(user.value, formData).then((value) {
      user.value.profileImageUrl = value.profileImageUrl;
      _updateMember();
    }, onError: (error) => sendErrorMessage(error));
  }
  void _updateMember(){
    MemberUpdateModel updateUserModel = MemberUpdateModel.fromJson(user.value.toJson());

    updateUserModel.nickname = user.value.nickname;
    _memberUseCase.updateMemberInfo(updateUserModel).then((value) {
      RxEventBus.getInstance().postEvent(MemberUserModel.fromJson(value.toJson()));
      Get.back();
    }, onError: (errMsg) => sendErrorMessage(errMsg));
  }
  void updateMemberInfo(Function(String msg) errorFunc) async {
    if (user.value.nickname.length < 3) {
      errorFunc('닉네임은 3글자 이상 입력해 주세요.');
      return;
    }

    if(pickedImage.value != null){
      _uploadImage();
    }else{
      _updateMember();
    }
  }

  @override
  void onEvent(MemberUserModel e) {
    user.value = e;
    nicknameController.text = user.value.nickname;
  }
}