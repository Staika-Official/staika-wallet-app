/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/21
/// Time: 10:17 오전
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/send_usecase.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/select_favorite_imp.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class SendFavoriteComponentController extends BaseGetXController implements SelectFavoriteImp<SendModel> {
  final RxList<SendModel> favoriteList = RxList();
  final SendUseCase _sendUseCase = SendUseCase();

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_sendUseCase);
  }

  @override
  void onReady() {
    super.onReady();
    _getFavoriteList();
  }

  _getFavoriteList() async{
    favoriteList.value = await _sendUseCase.getFavoriteList();
  }

  @override
  selectFavorite(SendModel item) {
    favoriteList.value = _sendUseCase.selectFavorite(favoriteList, item);
  }

  @override
  selectMember(SendModel model){
    model.whereType = WhereFromSelectMemberType.favorite;
    RxEventBus.getInstance().postOneEvent(model);
    Get.toNamed(Routes.coinPrice);
  }



}
