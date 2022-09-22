import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/send_member_component_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/09/02
/// Time: 2:20 오후
class FavoriteSearchMemberController extends SendMemberComponentController{

  @override
  selectMember(SendModel model) async {
    // final PreferenceSearchMemberSelectEvent event = PreferenceSearchMemberSelectEvent(model);
    // RxEventBus.getInstance().postEvent(event);
    // RxEventBus.getInstance().postOneEvent(event);
  }
  void favoriteChangItem(SendModel item){
    RxEventBus.getInstance().postEvent(AddToFavouriteCompletionEvent(item: item));
  }

}