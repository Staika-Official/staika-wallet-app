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
import 'package:staika_app/presentation/components/mixin/same_public_key_mixin.dart';
import 'package:staika_app/presentation/components/mixin/scroll_controller_mixin.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/select_favorite_imp.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/10
/// Time: 11:16 오전
///
class SendMemberComponentController extends BaseGetXController
    with ScrollControllerMixIn, SamePublicKeyMixin
    implements SelectFavoriteImp<SendModel> {
  final RxList<SendModel> friends = List<SendModel>.empty().obs;
  final RxString searchKeyword = RxString('');
  final SendUseCase _sendUseCase = SendUseCase();
  final Rx<SendMainViewIndexEvent> _event = Rx(SendMainViewIndexEvent());
  late OnEventSendMainViewTabIndex _onEventSendMainViewTabIndex;
  final TextEditingController textEditingController = TextEditingController();
  final RxBool isNextSearch = RxBool(true);
  Function(bool isFavorite)? _favoriteCallBack;

  @override
  List<BaseUseCase> creationUseCase() {
    return [_sendUseCase];
  }

  @override
  void onInit() {
    super.onInit();
    registerListScrollController(ScrollController());
    textEditingController.addListener(() {
      setEditText(textEditingController.text);
    });
    setListScrollController(getScrollController(), () {
      if (isNextSearch.value) {
        searchMember(cursorAddress: friends.last.publicKey, cursorNickname: friends.last.nickname);
      }
    });
    _onEventSendMainViewTabIndex =
        OnEventSendMainViewTabIndex(_event, WhereFromSelectMemberType.recent);
    addStreamSubscription('searchMember_index', _event.stream.listen((index) {
      friends.clear();
      clearText();
    }));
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

  searchMember({isDone = false, String cursorAddress = "", String cursorNickname = "", Function(String errorMsg)? error}) async {
    if (searchKeyword.value.isEmpty || searchKeyword.value.length < 3) {
      if (error != null) {
        error('3자 이상 입력해주세요.');
      }
      return;
    }
    if (isDone) {
      friends.clear();
    }
    const pageSize = 30;
    final List<SendModel> tempList = await _sendUseCase.searchMember(cursorAddress: cursorAddress, cursorNickname: cursorNickname, keyWord: searchKeyword.value ,size: pageSize, isOverLapCheck: true);
    isNextSearch.value =  tempList.length == pageSize;
    friends.addAll(tempList);
  }

  @override
  selectFavorite(SendModel item) async {
    _sendUseCase.selectFavorite(friends, item).then((value) {
      if (_favoriteCallBack != null) {
        _favoriteCallBack!(item.isFavorite);
      }
      friends.value = value;
    }, onError: (error) => sendErrorMessage(error));
  }

  @override
  selectMember(SendModel model) async {
    isSamePublicKey(model).then((value) {
      RxEventBus.getInstance().postOneEvent(model);
      Get.toNamed(Routes.coinPrice);
    }, onError: (error) => sendErrorMessage(error));
  }

  setFavoriteCallBack(Function(bool isFavorite) favoriteCallBack){
    _favoriteCallBack = favoriteCallBack;
  }
}
