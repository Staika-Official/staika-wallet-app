import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/core/services.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/member_usecase.dart';
import 'package:staika_app/domain/use_cases/social_login.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class PreferenceController extends BaseGetXController implements OnEventListener<SelfAuthenticationEvent>{
  final MemberUseCase _memberUseCase = MemberUseCase();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();
  final RxBool isCertified = false.obs;
  final Rx<MemberUserModel> user = Rx(MemberUserModel(id: -1));
  late OnEventMemberUserModel _eventMemberUserModel;
  final RxString version = RxString('v1.0.0');

  @override
  List<BaseUseCase> creationUseCase() {
    return [_memberUseCase];
  }

  @override
  void onInit() {
    _eventMemberUserModel = OnEventMemberUserModel(user);
    RxEventBus.getInstance().registerListener(this);
    _getVersion();
    super.onInit();
  }

  @override
  void onClose() {
    _eventMemberUserModel.unregisterListener();
    RxEventBus.getInstance().unRegisterListener(runtimeType);
    super.onClose();
  }

  _getVersion() async{
    PackageInfo info = await PackageInfo.fromPlatform();
    version.value = 'v${info.version}';
  }

  @override
  void onReady() async {
    super.onReady();
    user.update((user) async {
      user!.nickname = await _memberUseCase.nickname;
      user.profileImageUrl = await _memberUseCase.profileImageUrl;
    });
    isCertified.value = await _localSaveUseCase.loadIsCertified();
  }

  logout() async {
    _memberUseCase.signOut().then((value) async{
      _localSaveUseCase.removeData();
      String? socialTypeStr = await _localSaveUseCase.loadSocialType();
      if(socialTypeStr != null && socialTypeStr.isNotEmpty){
        SocialType socialType = SocialType.values.where((element) => element.name == socialTypeStr).first;
        await SocialLoginAndOutFactory().getSocialObject(socialType).logout();
      }
      AuthService.to.signInStep.value = SignInStep.init;
      _localSaveUseCase.saveSignInStep(step: SignInStep.init);
      Get.offAllNamed(Routes.init);
    }, onError: (err) => sendErrorMessage(err));
  }

  @override
  void onEvent(SelfAuthenticationEvent e) async {
    isCertified.value = await _localSaveUseCase.loadIsCertified();
  }
}
