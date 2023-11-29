import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/send_usecase.dart';
import 'package:staika_app/presentation/components/mixin/scroll_controller_mixin.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/select_favorite_imp.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';
import 'package:staika_app/presentation/pages/preference/favorite_edit_view.dart';
import 'package:staika_app/presentation/pages/preference/favorite_tab_view.dart';

class FavoriteController extends BaseGetXController with ScrollControllerMixIn, GetSingleTickerProviderStateMixin implements SelectFavoriteImp<SendModel> {
  final SendUseCase _sendUseCase = SendUseCase();
  final RxList<SendModel> friends = List<SendModel>.empty().obs;
  final Rx<AddToFavouriteCompletionEvent> isReloading = Rx(AddToFavouriteCompletionEvent(item: SendModel()));
  late OnPreferenceAddToFavouriteCompletionEvent onPreferenceAddToFavouriteCompletionEvent;

  @override
  List<BaseUseCase> creationUseCase() {
    return [_sendUseCase];
  }

  @override
  void onInit() {
    super.onInit();
    registerListScrollController(ScrollController());
    getFavoriteList();
    onPreferenceAddToFavouriteCompletionEvent = OnPreferenceAddToFavouriteCompletionEvent(isReloading);
    isReloading.listen((event) {
      getFavoriteList();
      // try {
      //   if(event.isEdit){
      //     final item = friends.where((p0) => p0.idx == event.item.idx).first;
      //     final index = friends.indexOf(item);
      //     friends.removeAt(index);
      //     friends.insert(index, event.item);
      //     friends.refresh();
      //     return;
      //   }
      //   final item = friends.where((p0) => p0.publicKey == event.item.publicKey).first;
      //   if(item.isFavorite) {
      //     friends.remove(item);
      //   }else{
      //     final index = friends.indexOf(item);
      //     friends.elementAt(index).isFavorite =!friends.elementAt(index).isFavorite;
      //
      //   }
      //
      //   friends.refresh();
      // } catch (e) {
      //   if(friends.isNotEmpty){
      //     final lastItem = friends.last;
      //     event.item.idx = lastItem.idx++;
      //   }else{
      //     event.item.idx = 0;
      //   }
      //   event.item.isFavorite = true;
      //   friends.insert(0, event.item);
      //   // friends.add(event.item);
      //   friends.refresh();
      // }

      // friends.add(event.item);
    });
  }

  @override
  selectMember(SendModel member) {
    Get.to(() => FavoriteEditView(model: member), opaque: false, transition: Transition.downToUp, fullscreenDialog: true);
    // Get.bottomSheet(isScrollControlled: true,FavoriteEditView(model: member));
  }

  @override
  void onClose() {
    super.onClose();
    onPreferenceAddToFavouriteCompletionEvent.unRegisterListener();
  }

  getFavoriteList() {
    _sendUseCase.getFavoriteList().then((value) => friends.value = value, onError: (error) => sendErrorMessage(error));
  }

  updateText(String text, RxString target) {
    target.value = text;
  }

  void addFavoriteView(BuildContext context) {
    Get.to(() => FavoriteTabView(), opaque: false, transition: Transition.downToUp, fullscreenDialog: true);
    // Get.bottomSheet(isScrollControlled: true,
    //     FavoriteTabView()
    // );
  }

  @override
  selectFavorite(SendModel item, {Function({required String msg})? toast}) {
    _sendUseCase.selectFavorite(friends, item).then((value) {
      if (toast != null) {
        toast(msg: item.isFavorite ? Lang.current.favourite_added : Lang.current.favourite_removed);
      }
      friends.value = value;
    }, onError: (error) => sendErrorMessage(error));
  }
}
