import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/send_usecase.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/select_favorite_imp.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 11:33 오전
class SendRecentComponentController extends BaseGetXController implements SelectFavoriteImp<SendModel> {
  final RxList<SendModel> recentList = RxList();
  final SendUseCase _sendUseCase = SendUseCase();

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_sendUseCase);
  }

  @override
  void onReady() {
    super.onReady();
    _getRecentList();
  }

  _getRecentList() async{
    recentList.value = await _sendUseCase.getRecentMember();
  }

  @override
  selectFavorite(SendModel item) {
    recentList.value =_sendUseCase.selectFavorite(recentList, item);
  }

  selectSendMember(SendModel item){
    RxEventBus.getInstance().postOneEvent(item);
    Get.toNamed(Routes.coinPrice);
  }

  @override
  selectMember(SendModel member) {
    member.whereType = WhereFromSelectMemberType.recent;
    RxEventBus.getInstance().postOneEvent(member);
    Get.toNamed(Routes.coinPrice);
  }

}
