/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/21
/// Time: 10:17 오전
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/send_usecase.dart';
import 'package:staika_app/presentation/components/mixin/same_public_key_mixin.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/select_favorite_imp.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class SendFavoriteComponentController extends BaseGetXController with SamePublicKeyMixin implements SelectFavoriteImp<SendModel> {
  final RxList<SendModel> favoriteList = RxList();
  final SendUseCase _sendUseCase = SendUseCase();
  final Rx<SendMainViewIndexEvent> _event = Rx(SendMainViewIndexEvent());
  late OnEventSendMainViewTabIndex _onEventSendMainViewTabIndex;

  @override
  List<BaseUseCase> creationUseCase() {
    return [_sendUseCase];
  }

  @override
  void onInit() {
    super.onInit();

    _onEventSendMainViewTabIndex = OnEventSendMainViewTabIndex(_event, WhereFromSelectMemberType.favorite);
    addStreamSubscription('favorite_index',_event.stream.skip(1).listen((index) {
      _getFavoriteList();
    }));
  }

  @override
  void onReady() {
    super.onReady();
    _getFavoriteList();
  }

  _getFavoriteList() async {
    favoriteList.value = await _sendUseCase.getFavoriteList();
  }

  @override
  void onClose() {
    _onEventSendMainViewTabIndex.unRegisterListener();
    super.onClose();
  }

  @override
  selectFavorite(SendModel item) async {
    _sendUseCase.selectFavorite(favoriteList, item)
    .then((value) {
      favoriteList.value = value;
    },onError: (error) => sendErrorMessage(error));
  }

  @override
  selectMember(SendModel model) async{
    isSamePublicKey(model).then((value) {
      RxEventBus.getInstance().postOneEvent(model);
      Get.toNamed(Routes.coinPrice);
    },onError: (error) => sendErrorMessage(error));

  }
}
