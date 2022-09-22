import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/send_usecase.dart';
import 'package:staika_app/presentation/components/mixin/keyboard_visibility_mixin.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';
import 'package:rxdart/rxdart.dart' as RX;

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/09/02
/// Time: 2:49 오후
class FavoriteAddressInputController extends BaseGetXController with KeyboardVisibilityMixin implements OnEventListener<PreferenceSearchMemberSelectEvent>{
  final TextEditingController addressController = TextEditingController();
  final TextEditingController favoriteNameController = TextEditingController();
  final RxString favoriteName = ''.obs;
  final RxString walletAddress = ''.obs;
  final RxBool isKeyboardVisible = false.obs;
  final SendUseCase _sendUseCase = SendUseCase();
  final RxBool isValid = RxBool(false);
  late OnPreferenceSearchMemberSelect onPreferenceSearchMemberSelect;
  late OnPreferenceSearchMemberTabSelectEvent onPreferenceSearchMemberTabSelectEvent;
  final Rx<PreferenceSearchMemberSelectEvent> selectEvent = Rx(PreferenceSearchMemberSelectEvent(SendModel()));
  final Rx<PreferenceSearchMemberTabSelectEvent> isSelect = Rx(PreferenceSearchMemberTabSelectEvent());
  @override
  List<BaseUseCase> creationUseCase() {
    return [_sendUseCase];
  }

  @override
  void onInit() {
    super.onInit();
    RxEventBus.getInstance().oneEventRegisterListener(this);
    isValid.bindStream(RX.CombineLatestStream.combine2<String, String, bool>(walletAddress.stream, favoriteName.stream, (address, name) {
      return address.isNotEmpty && name.isNotEmpty;
    }));
    onPreferenceSearchMemberSelect = OnPreferenceSearchMemberSelect(selectEvent);
    onPreferenceSearchMemberTabSelectEvent = OnPreferenceSearchMemberTabSelectEvent(isSelect);
    addStreamSubscription('keybord', initKeyboardVisibilityListener(isKeyboardVisible));

    addRxItems([isValid, favoriteName, walletAddress ,isKeyboardVisible]);

    isSelect.listen((value) {
      final PreferenceSearchMemberSelectEvent  event = PreferenceSearchMemberSelectEvent(SendModel());
      _setAddressAndName(event);
    });

    selectEvent.listen((sendModel) {
      _setAddressAndName(sendModel);
    });
  }

  addressUpdateText(String text) {
    walletAddress.value = text;
  }

  favoriteNameUpdateText(String text) {
    favoriteName.value = text;
  }

  void addToFavourite() {
    _sendUseCase.addFavorite(walletAddress.value, favoriteName.value).then((value) {
      final PreferenceSearchMemberSelectEvent selectEvent = PreferenceSearchMemberSelectEvent(SendModel());
      RxEventBus.getInstance().postOneEvent(selectEvent);
      Get.back();
      final SendModel model = SendModel(
        publicKey: value.publicKey,
        userId: value.userId,
        favoritesName: value.favoritesName,
        email: value.email,
        favoritesId: value.favoritesId,
        nickname: value.nickname,
        profileImageUrl: value.profileImageUrl,
        walletId: value.walletId,
        isFavorite: value.favoritesName.isNotEmpty,
        whereType: WhereFromSelectMemberType.favorite,
        walletName: value.walletName,
        viewType: value.email.isEmpty ? 2 : 3,
      );
      final AddToFavouriteCompletionEvent event = AddToFavouriteCompletionEvent(item: model);
      RxEventBus.getInstance().postEvent(event);
    }, onError: (error) => {sendErrorMessage(error)});
  }

  @override
  void onClose() {
    addressController.dispose();
    favoriteNameController.dispose();
    onPreferenceSearchMemberSelect.unRegisterListener();
    super.onClose();
  }

  @override
  void onEvent(PreferenceSearchMemberSelectEvent e) {
    _setAddressAndName(e);
  }

  void _setAddressAndName(PreferenceSearchMemberSelectEvent e) {
     addressController.text = e.model.publicKey;
    addressUpdateText(addressController.text);
    favoriteNameUpdateText(favoriteNameController.text);
  }

}
