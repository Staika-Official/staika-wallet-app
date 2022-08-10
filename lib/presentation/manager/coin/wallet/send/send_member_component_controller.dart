import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/send_usecase.dart';
import 'package:staika_app/presentation/components/mixin/scroll_controller_mixin.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/select_favorite_imp.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 11:16 오전
///
class SendMemberComponentController extends BaseGetXController with ScrollControllerMixIn implements SelectFavoriteImp<SendModel> {
  final RxList<SendModel> friends = List<SendModel>.empty().obs;
  final RxString searchKeyword = RxString('');
  final SendUseCase _sendUseCase = SendUseCase();
  final Rx<SendMainViewIndexEvent> _event = Rx(SendMainViewIndexEvent());
  late OnEventSendMainViewTabIndex _onEventSendMainViewTabIndex;
  final TextEditingController textEditingController = TextEditingController();

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_sendUseCase);
  }

  @override
  void onInit() {
    super.onInit();
    listScrollController = ScrollController();
    textEditingController.addListener(() {
      setEditText(textEditingController.text);
    });
    setListScrollController(listScrollController!, () => searchMember(cursorAddress: friends.last.publicKey, cursorNickname: friends.last.nickname));
    _onEventSendMainViewTabIndex = OnEventSendMainViewTabIndex(_event, WhereFromSelectMemberType.recent);
    _event.stream.listen((index) {
      friends.clear();
      clearText();
    });
  }

  @override
  void onClose() {
    super.onClose();
    _onEventSendMainViewTabIndex.unRegisterListener();
    textEditingController.dispose();
  }

  setEditText(String text) {
    searchKeyword.value = text;
  }

  void clearText() {
    textEditingController.clear();
  }

  searchMember({isDone = false, String cursorAddress = "", String cursorNickname = ""}) async {
    if (searchKeyword.value.isEmpty || searchKeyword.value.length < 4) {
      Get.showSnackbar(
        const GetSnackBar(
          borderRadius: 50,
          backgroundColor: Color.fromRGBO(0, 0, 0, 0.6),
          maxWidth: 300,
          margin: EdgeInsets.only(
            bottom: 20,
          ),
          animationDuration: Duration(milliseconds: 200),
          duration: Duration(seconds: 3),
          messageText: Text(
            '4자 이상 입력해주세요',
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
      return;
    }
    if (isDone) {
      friends.clear();
    }
    friends.addAll(await _sendUseCase.searchMember(cursorAddress: cursorAddress, cursorNickname: cursorNickname, keyWord: searchKeyword.value));
  }

  @override
  selectFavorite(SendModel item) {
    friends.value = _sendUseCase.selectFavorite(friends, item);
  }

  @override
  selectMember(SendModel model) {
    RxEventBus.getInstance().postOneEvent(model);
    Get.toNamed(Routes.coinPrice);
  }
}
