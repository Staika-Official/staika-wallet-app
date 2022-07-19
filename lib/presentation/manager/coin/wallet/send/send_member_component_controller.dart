
import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
/// Time: 11:16 오전
///
class SendMemberComponentController extends BaseGetXController
    implements SelectFavoriteImp<SendModel> {
  final RxList<SendModel> friends = List<SendModel>.empty().obs;
  final RxString searchKeyword = RxString('');
  final SendUseCase _sendUseCase = SendUseCase();
  final ScrollController listScrollController = ScrollController();
  final RxBool _isPaging = RxBool(false);

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_sendUseCase);
  }

  @override
  void onInit() {
    super.onInit();
    listScrollController.addListener(() {
      // 스크롤 바닥다되감?
      if (_isPaging.value == false) {

        final nextPageTrigger = 0.8 * listScrollController.position.maxScrollExtent;
        print('listScrollController.offset ${listScrollController.position.pixels }');
        print('nextPageTrigger ${nextPageTrigger}');
        if (listScrollController.position.pixels >= nextPageTrigger) {
          _isPaging.value = true;
          searchMember(
              lastMemberWalletNickName: friends.last.nickname,
              lastMemberWalletPublicKey: friends.last.publicKey);
        }
      }
    });
  }

  setEditText(String text) {
    searchKeyword.value = text;
  }

  searchMember(
      {String lastMemberWalletPublicKey = "", String lastMemberWalletNickName = ""}) async {
    if (searchKeyword.value.isEmpty) {
      return;
    }
    if (friends.isEmpty) {
      friends.value = await _sendUseCase.searchMember(
          lastMemberWalletPublicKey: lastMemberWalletPublicKey,
          lastMemberWalletNickName: lastMemberWalletNickName,
          keyWord: searchKeyword.value);
    } else {
      friends.addAll(await _sendUseCase.searchMember(
          lastMemberWalletPublicKey: lastMemberWalletPublicKey,
          lastMemberWalletNickName: lastMemberWalletNickName,
          keyWord: searchKeyword.value));
      _isPaging.value = false;
    }
  }

  @override
  selectFavorite(SendModel item) {
    friends.value = _sendUseCase.selectFavorite(friends, item);
  }
  selectMember(SendModel model){
    RxEventBus.getInstance().postOneEvent(model);
    Get.toNamed(Routes.coinPassword);
  }
}
