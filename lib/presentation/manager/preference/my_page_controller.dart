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

class MyPageController extends BaseGetXController with KeyboardVisibilityMixin {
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
  final Rx<String> initNickName = RxString('');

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
    _memberUseCase
        .getMemberUserInfo()
        .then((value) {
          user.value = value;
          initNickName.value = value.nickname;
      }, onError: (error) => sendErrorMessage(error));
  }

  void pickImage() async {
    XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      maxHeight: 1080,
      maxWidth: 1920,
      imageQuality: 100,
    );

    if(image == null){
      sendErrorMessage('지원되지 않는 파일이거나, 파일의 용량이 너무 큽니다.');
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

  void copyWalletAddress() {
    Clipboard.setData(ClipboardData(text: address.value));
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
    final RegExp specialChar = RegExp(r'[!@#$%^&*(),.?":{}|<>]');
    if (user.value.nickname.contains(specialChar)) {
      errorFunc('특수문자 제거해 주세요.');
      return;
    }

    MemberUpdateModel updateUserModel = MemberUpdateModel(id: user.value.id);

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
        toggleEditMode();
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
      toggleEditMode();
    }

    /////////////////////////////////////////////////////////////
    /*
    if (pickedImage.value != null) {
      await postProfileImage();
      updateUserModel.profileImageUrl = user.value.profileImageUrl;
      await Future.delayed(const Duration(seconds: 1));
    }

    if ((user.value.email != user.value.nickname) || pickedImage.value != null) {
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
    }
    toggleEditMode();
    */
  }

  Future<void> postProfileImage() async {
    dio.MultipartFile profileImage = await dio.MultipartFile.fromFile(pickedImage.value!.path);
    dio.FormData formData = dio.FormData.fromMap({
      'profileImage': profileImage,
    });
    _memberUseCase.postProfileImage(user.value, formData).then((value) {
      user.update((user) {
        user!.profileImageUrl = value.profileImageUrl;
      });
    }, onError: (error) => sendErrorMessage(error));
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
