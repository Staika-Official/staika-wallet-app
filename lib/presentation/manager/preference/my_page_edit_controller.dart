import 'dart:typed_data';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/member_update_model.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/member_usecase.dart';
import 'package:staika_app/presentation/components/mixin/keyboard_visibility_mixin.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';


class MyPageEditController extends BaseGetXController with KeyboardVisibilityMixin implements OnEventListener<MemberUserModel>{
  final ImagePicker _picker = ImagePicker();
  final Rx<XFile?> pickedImage = Rx(null);
  final Rx<MemberUserModel> user = Rx(MemberUserModel(id: -1));
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();
  final int maxNickNameLength = 20;
  final RxBool isKeyboardVisible = false.obs;
  final MemberUseCase _memberUseCase = MemberUseCase();
  // final Rx<String> initNickName = RxString('');
  final RxString address = ''.obs;
  final TextEditingController nicknameController = TextEditingController();
  final RegExp specialChar = RegExp(r'[!@#$%^&*(),.?":{}|<>]');

  @override
  List<BaseUseCase> creationUseCase() {
    return [_memberUseCase];
  }

  @override
  void onInit() async {
    super.onInit();
    registerKeyboardSubscription(initKeyboardVisibilityListener(isKeyboardVisible));
    address.value = (await _localSaveUseCase.loadPublicKey())!;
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
      noImageCallback('선택 된 사진이 없거나 용량 초과, 파일 형식 오류로 인해 프로필 사진을 업데이트할 수 없습니다.');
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
      print(user.nickname);
    });
  }
  void uploadImage(errorFunc) async{
    dio.MultipartFile profileImage = await dio.MultipartFile.fromFile(pickedImage.value!.path);
    dio.FormData formData = dio.FormData.fromMap({'profileImage': profileImage});
    _memberUseCase.postProfileImage(user.value, formData).then((value) {
      user.value.profileImageUrl = value.profileImageUrl;
      updateMember(errorFunc);
    }, onError: (error) => errorFunc(error));
  }
  void updateMember(errorFunc){
    MemberUpdateModel updateUserModel = MemberUpdateModel.fromJson(user.value.toJson());

    updateUserModel.nickname = user.value.nickname;
    _memberUseCase.updateMemberInfo(updateUserModel).then((value) {
      RxEventBus.getInstance().postEvent(MemberUserModel.fromJson(value.toJson()));
      Get.back();
    }, onError: (errMsg) => errorFunc(errMsg));
  }
  void updateMemberInfo(Function(String msg) errorFunc) async {
    if (user.value.nickname.length < 3) {
      errorFunc('닉네임은 3글자 이상 입력해 주세요.');
      return;
    }

    if (user.value.nickname.length > 20) {
      errorFunc('20글자 이하로 입력해 주세요.');
      return;
    }

    if (user.value.nickname.contains(specialChar)) {
      errorFunc('특수문자를 제거해 주세요.');
      return;
    }

    if(pickedImage.value != null){
      uploadImage(errorFunc);
    }else{
      updateMember(errorFunc);
    }


    ///////////////////////////////////////////////////////////////////////////////////

    /*final MemberUpdateModel updateUserModel = MemberUpdateModel(id: user.value.id);

    if (pickedImage.value != null) {
      dio.MultipartFile profileImage = await dio.MultipartFile.fromFile(pickedImage.value!.path);
      dio.FormData formData = dio.FormData.fromMap({
        'profileImage': profileImage,
      });
      _memberUseCase.postProfileImage(user.value, formData).then((value) {
        user.update((user) {
          user!.profileImageUrl = value.profileImageUrl;
        });
        updateUserModel.profileImageUrl = user.value.profileImageUrl;

        if (user.value.email != user.value.nickname) {
          updateUserModel.nickname = user.value.nickname;
        }
        _memberUseCase.updateMemberInfo(updateUserModel).then((value) {
          initNickName.value = value.nickname;
          RxEventBus.getInstance().postEvent(MemberUserModel.fromJson(value.toJson()));
        }, onError: (errMsg) {
          updateNickName(initNickName.value);
          errorFunc(errMsg);
        });
      }, onError: (error) => sendErrorMessage(error));
    }else if(user.value.email != user.value.nickname){
      updateUserModel.nickname = user.value.nickname;
      _memberUseCase.updateMemberInfo(updateUserModel).then((value) {
        initNickName.value = value.nickname;
        RxEventBus.getInstance().postEvent(MemberUserModel.fromJson(value.toJson()));
      }, onError: (errMsg) {
        updateNickName(initNickName.value);
        errorFunc(errMsg);
      });
    }*/
  }

  @override
  void onEvent(MemberUserModel e) {
    user.value = e;
    nicknameController.text = user.value.nickname;
  }
}