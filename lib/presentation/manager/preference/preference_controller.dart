import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/core/services.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/login_usecase.dart';
import 'package:staika_app/domain/use_cases/member_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class PreferenceController extends BaseGetXController {
  final MemberUseCase _memberUseCase = MemberUseCase();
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
    _getVersion();
    super.onInit();
  }

  @override
  void onClose() {
    _eventMemberUserModel.unregisterListener();
    super.onClose();
  }

  _getVersion() async {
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
  }

  logout() async {
    _memberUseCase.signOut().then((value) async {
      final LoginAndOutUseCase useCase = LoginAndOutUseCase();
      useCase.logout().then((value) {
        if (value) {
          AuthService.to.signInStep.value = SignInStep.init;
          Get.offAllNamed(Routes.init);
        }
      });
    }, onError: (err) => sendErrorMessage(err));
  }
}
