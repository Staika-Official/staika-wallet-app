import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/repositories/local_repository.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/send_usecase.dart';
import 'package:staika_app/presentation/components/mixin/keyboard_visibility_mixin.dart';
import 'package:staika_app/presentation/components/mixin/scroll_controller_mixin.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/select_favorite_imp.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';
import 'package:staika_app/presentation/pages/preference/favorite_edit_view.dart';
import 'package:staika_app/presentation/pages/preference/favorite_tab_view.dart';

class FavoriteController extends BaseGetXController
    with  ScrollControllerMixIn, GetSingleTickerProviderStateMixin
    implements SelectFavoriteImp<SendModel> {
  final SendUseCase _sendUseCase = SendUseCase();
  final RxList<SendModel> friends = List<SendModel>.empty().obs;
  final Rx<AddToFavouriteCompletionEvent> isReloading = Rx(AddToFavouriteCompletionEvent(item: SendModel()));
  late OnPreferenceAddToFavouriteCompletionEvent  onPreferenceAddToFavouriteCompletionEvent;
  Function(SendModel item)? _favoriteCallBack;

  @override
  List<BaseUseCase> creationUseCase() {
    return [_sendUseCase];
  }
  //
  // setFavoriteCallBack(Function(SendModel item) favoriteCallBack){
  //
  //   _favoriteCallBack = favoriteCallBack;
  // }

  @override
  void onInit() {
    super.onInit();
    registerListScrollController(ScrollController());
    getFavoriteList();
    onPreferenceAddToFavouriteCompletionEvent = OnPreferenceAddToFavouriteCompletionEvent(isReloading);
    isReloading.listen((event) {
      try {
        final item = friends.where((p0) => p0.publicKey == event.item.publicKey).first;
        if(event.isEdit){
          final index = friends.indexOf(item);
          friends.removeAt(index);
          friends.insert(index, event.item);
          friends.refresh();
          return;
        }
        friends.remove(item);
        friends.refresh();
      } catch (e) {
        if(friends.isNotEmpty){
          final lastItem = friends.last;
          event.item.idx = lastItem.idx++;
        }else{
          event.item.idx = 0;
        }
        event.item.isFavorite = true;
        friends.add(event.item);
        friends.refresh();
      }


      // friends.add(event.item);
    });
  }

  @override
  selectMember(SendModel member) {
    Get.to(()=> FavoriteEditView(model: member),opaque: false,transition: Transition.downToUp,fullscreenDialog: true);
    // Get.bottomSheet(isScrollControlled: true,FavoriteEditView(model: member));
  }

  @override
  void onClose() {
    super.onClose();
    onPreferenceAddToFavouriteCompletionEvent.unRegisterListener();
  }

  @override
  selectFavorite(SendModel item) async {
    _sendUseCase.selectFavorite(friends, item).then((value) {
      if (_favoriteCallBack != null) {
        _favoriteCallBack!(item);
      }
      friends.value = value;
    }, onError: (error) => sendErrorMessage(error));
  }



  getFavoriteList() {
    _sendUseCase
        .getFavoriteList()
        .then((value) => friends.value = value, onError: (error) => sendErrorMessage(error));
  }


  updateText(String text, RxString target) {
    target.value = text;
  }

  void addFavoriteView(BuildContext context) {
    Get.to(()=> FavoriteTabView(),opaque: false,transition: Transition.downToUp,fullscreenDialog: true);
    // Get.bottomSheet(isScrollControlled: true,
    //     FavoriteTabView()
    // );
  }



}
