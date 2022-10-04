import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/send_usecase.dart';
import 'package:staika_app/presentation/components/mixin/same_public_key_mixin.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/select_favorite_imp.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 11:33 오전
class SendRecentComponentController extends BaseGetXController with SamePublicKeyMixin implements SelectFavoriteImp<SendModel> {
  final RxList<SendModel> recentList = RxList();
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
    _onEventSendMainViewTabIndex = OnEventSendMainViewTabIndex(_event, WhereFromSelectMemberType.recent);
    addStreamSubscription('recent_index', _event.stream.skip(1).listen((index) {
      _getRecentList();
    }));
  }

  @override
  void onReady() {
    super.onReady();
    _getRecentList();
  }

  @override
  void onClose() {
    super.onClose();
    _onEventSendMainViewTabIndex.unRegisterListener();
  }

  _getRecentList() async {
    recentList.value = await _sendUseCase.getRecentMember();
  }

  @override
  selectFavorite(SendModel item, {Function({required String msg})? toast}) {
    _sendUseCase.selectFavorite(recentList, item).then((value) {
      recentList.value = value;
    },onError: (error) => sendErrorMessage(error));
  }

  @override
  selectMember(SendModel member) {
    isSamePublicKey(member).then((value) {
      RxEventBus.getInstance().postOneEvent(member);
      Get.toNamed(Routes.coinPrice);
    },onError: (error) => sendErrorMessage(error));


  }
}
