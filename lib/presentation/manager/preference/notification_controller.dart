import 'package:get/get.dart';
import 'package:staika_app/data/models/member_update_model.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/member_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class NotificationController extends BaseGetXController {
  final MemberUseCase _memberUseCase = MemberUseCase();
  final RxBool transactionNotification = false.obs;
  final RxBool eventNotification = false.obs;
  final RxInt userId = (-1).obs;

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_memberUseCase);
  }

  @override
  void onInit() async {
    super.onInit();
    setNotificationSettings();
  }

  void setNotificationSettings() async {
    MemberUserModel userModel = await _memberUseCase.getMemberUserInfo();
    userId.value = userModel.id;
    transactionNotification.value = userModel.alarmTransaction;
    eventNotification.value = userModel.alarmEvent;
  }

  void toggleSwitch(newValue, type) {
    MemberUpdateModel updateModel = MemberUpdateModel(id: userId.value);

    switch (type) {
      case "TRANS":
        transactionNotification.value = newValue;
        updateModel.alarmTransaction = newValue;
        break;
      case "EVENT":
        eventNotification.value = newValue;
        updateModel.alarmEvent = newValue;
        break;
    }

    _memberUseCase.updateMemberInfo(updateModel);
  }
}
