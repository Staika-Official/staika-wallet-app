import 'package:flutter/material.dart';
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
/// Time: 11:16 오전
///
class SendMemberComponentController extends BaseGetXController implements SelectFavoriteImp<SendModel> {
  final RxList<SendModel> friends = List<SendModel>.empty().obs;
  final RxString searchKeyword = RxString('');
  final SendUseCase _sendUseCase = SendUseCase();
  final ScrollController listScrollController = ScrollController();

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_sendUseCase);
  }

  @override
  void onInit() {
    super.onInit();
    listScrollController.addListener(() {
      double trigger = _offset * listScrollController.position.maxScrollExtent;
      if (listScrollController.position.pixels > trigger) {
        if (!_isTriggered) {
          _isTriggered = true;
        } else {
          _offset = 10;
          searchMember(cursorAddress: friends.last.publicKey, cursorNickname: friends.last.nickname);
        }
      }
    });
  }

  double _offset = 0.8;
  bool _isTriggered = false;

  setEditText(String text) {
    searchKeyword.value = text;
  }

  searchMember({String cursorAddress = "", String cursorNickname = ""}) async {
    if (searchKeyword.value.isEmpty) {
      return;
    }
    if (friends.isEmpty) {
      friends.value = await _sendUseCase.searchMember(cursorAddress: cursorAddress, cursorNickname: cursorNickname, keyWord: searchKeyword.value);
    } else {
      List<SendModel> list = await _sendUseCase.searchMember(cursorAddress: cursorAddress, cursorNickname: cursorNickname, keyWord: searchKeyword.value);
      friends.addAll(list);
    }
    _offset = 0.8;
    _isTriggered = false;
  }

  @override
  selectFavorite(SendModel item) {
    friends.value = _sendUseCase.selectFavorite(friends, item);
  }

  @override
  selectMember(SendModel model) {
    model.whereType = WhereFromSelectMemberType.memberSearch;
    RxEventBus.getInstance().postOneEvent(model);
    Get.toNamed(Routes.coinPrice);
  }
}
