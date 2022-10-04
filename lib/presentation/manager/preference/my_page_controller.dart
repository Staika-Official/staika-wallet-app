import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;
import 'package:image_picker/image_picker.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/domain/entity/member_user_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/member_usecase.dart';
import 'package:staika_app/presentation/components/mixin/base_view_mixin.dart';
import 'package:staika_app/presentation/components/mixin/keyboard_visibility_mixin.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class MyPageController extends BaseGetXController with KeyboardVisibilityMixin {
  final MemberUseCase _memberUseCase = MemberUseCase();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();
  final Rx<MemberUserModel> user = Rx(MemberUserModel(id: -1));
  final Rx<XFile?> pickedImage = Rx(null);
  final RxString address = ''.obs;
  final int maxNickNameLength = 20;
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

  void getMemberInfo() {
    _memberUseCase
        .getMemberUserInfo()
        .then((value) {
          user.value = value;
          initNickName.value = value.nickname;
      }, onError: (error) => sendErrorMessage(error));
  }

  void copyWalletAddress() {
    Clipboard.setData(ClipboardData(text: address.value));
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

  void modify(){
    RxEventBus.getInstance().postOneEvent(MemberUserModel.fromJson(user.value.toJson()));
    Get.toNamed(Routes.myPageEdit);
  }
}
