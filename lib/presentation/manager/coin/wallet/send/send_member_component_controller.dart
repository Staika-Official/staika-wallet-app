import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/platform_users_model.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/user_model.dart';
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
class SendMemberComponentController extends BaseGetXController with ScrollControllerMixIn, SamePublicKeyMixin implements SelectFavoriteImp<SendModel> {
  final RxList<SendModel> friends = List<SendModel>.empty().obs;
  final RxList<PlatformUsersModel> platformUsers = RxList.empty();
  final RxString searchKeyword = RxString('');
  final SendUseCase _sendUseCase = SendUseCase();
  final Rx<SendMainViewIndexEvent> _event = Rx(SendMainViewIndexEvent());
  late OnEventSendMainViewTabIndex _onEventSendMainViewTabIndex;
  final TextEditingController textEditingController = TextEditingController();
  final RxBool isNextSearch = RxBool(true);
  final RxBool isShowConfirmSelection = RxBool(false);
  final Rxn<SendModel> selectedSendModel = Rxn();

  @override
  List<BaseUseCase> creationUseCase() {
    return [_sendUseCase];
  }

  SendUseCase getSendIseCase() {
    return _sendUseCase;
  }

  @override
  void onInit() {
    super.onInit();
    registerListScrollController(ScrollController());
    textEditingController.addListener(() {
      setEditText(textEditingController.text);
    });
    _onEventSendMainViewTabIndex = OnEventSendMainViewTabIndex(_event, WhereFromSelectMemberType.memberSearch);
    // addStreamSubscription('searchMember_index', _event.stream.listen((index) {
    //   friends.clear();
    //   clearText();
    // }));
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

  searchMember({isDone = false, Function(String errorMsg)? error}) async {
    if (searchKeyword.value.isEmpty) {
      // if (error != null) {
      //   error(Lang.current.more_char);
      // }
      return;
    }
    if (isDone) {
      // friends.clear();
      platformUsers.clear();
    }

    // final List<SendModel> tempList = await _sendUseCase.searchMemberByNickname(nickname: searchKeyword.value, isOverLapCheck: true);
    final List<PlatformUsersModel> platformUserList = await _sendUseCase.searchNickname(nickname: searchKeyword.value, isOverLapCheck: true);
    // friends.addAll(tempList);
    platformUsers.addAll(platformUserList);
  }

  @override
  selectFavorite(SendModel item, {Function({required String msg})? toast}) {
    _sendUseCase.selectFavorite(friends, item).then((value) {
      friends.value = value;
    }, onError: (error) => sendErrorMessage(error));
  }

  selectFavoriteFromSearch(UserModel item) {
    _sendUseCase.selectFavoriteSearch(platformUsers, item).then((value) {
      platformUsers.value = value;
    }, onError: (error) => sendErrorMessage(error));
  }

  @override
  selectMember(SendModel model) async {
    isSamePublicKey(model).then((value) {
      RxEventBus.getInstance().postOneEvent(model);
      Get.toNamed(Routes.coinPrice);
    }, onError: (error) => sendErrorMessage(error));
  }

  void selectMemberFromSearch(String platform, UserModel model) async {
    SendModel sendModel = SendModel.fromJson(model.toJson());
    sendModel.whereType = WhereFromSelectMemberType.memberSearch;
    sendModel.platform = platform;
    await _sendUseCase.getAddress(model.userId.toString()).then((wallet) {
      sendModel.publicKey = wallet.publicKey;
      isSamePublicKey(sendModel).then((value) {
        isShowConfirmSelection.value = true;
        selectedSendModel.value = sendModel;
      }, onError: (error) => sendErrorMessage(error));
    }).catchError((errorMessage) => sendErrorMessage(errorMessage));
  }

  void confirmSelection() {
    RxEventBus.getInstance().postOneEvent(selectedSendModel.value!);
    Get.toNamed(Routes.coinPrice);
  }

  void copyWalletAddress() {
    Clipboard.setData(ClipboardData(text: selectedSendModel.value!.publicKey));
  }

  String getClientName(String clientId) {
    Locale? locale = Get.locale;
    String clientName = '';
    if (locale?.languageCode == 'ko') {
      switch (clientId) {
        case 'DEFENGO':
          clientName = '디펭고';
          break;
        case 'WALLET':
          clientName = '스타이카';
          break;
        case 'GAZAGO':
          clientName = '가자고';
          break;
      }
    } else {
      switch (clientId) {
        case 'DEFENGO':
          clientName = 'Defengo';
          break;
        case 'WALLET':
          clientName = 'Staika';
          break;
        case 'GAZAGO':
          clientName = 'Gazago';
          break;
      }
    }
    return clientName;
  }
}
