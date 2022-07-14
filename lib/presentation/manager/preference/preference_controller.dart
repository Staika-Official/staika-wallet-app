import 'package:get/get.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/member_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class PreferenceController extends BaseGetXController {
  final MemberUseCase _memberUseCase = MemberUseCase();
  final RxString displayNickname = ''.obs;
  final Rx<MemberUserModel> user = Rx(MemberUserModel(id: -1));

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_memberUseCase);
  }

  @override
  void onInit() async {
    super.onInit();
    getMemberInfo();
    getNickname();
  }

  void getMemberInfo() async {
    user.value = await _memberUseCase.getMemberUserInfo();
  }

  void getNickname() async {
    displayNickname.value = await _memberUseCase.getNickname();
  }
}
