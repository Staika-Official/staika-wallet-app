import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/send_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';
import 'package:rxdart/rxdart.dart' as RX;

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/09/02
/// Time: 2:49 오후
class FavoriteAddressEditController extends BaseGetXController {
  final TextEditingController addressController = TextEditingController();
  final TextEditingController favoriteNameController = TextEditingController();
  final RxString favoriteName = ''.obs;
  final RxString walletAddress = ''.obs;
  final RxBool isKeyboardVisible = false.obs;
  final SendUseCase _sendUseCase = SendUseCase();
  final RxBool isValid = RxBool(false);
  late SendModel _sendModel;

  FavoriteAddressEditController(SendModel model){
    _sendModel = model;
  }

  @override
  List<BaseUseCase> creationUseCase() {
    return [_sendUseCase];
  }

  @override
  void onInit() {
    super.onInit();
    isValid.bindStream(RX.CombineLatestStream.combine2<String, String, bool>(walletAddress.stream, favoriteName.stream, (address, name) {
      return address.isNotEmpty && name.isNotEmpty;
    }));

    addRxItems([isValid, favoriteName, walletAddress ,isKeyboardVisible]);

  }

  @override
  void onReady() {
    super.onReady();
    _setAddressAndName(_sendModel);
  }

  addressUpdateText(String text) {
    walletAddress.value = text;
  }

  favoriteNameUpdateText(String text) {
    favoriteName.value = text;
  }

  void editToFavourite() {
    _sendUseCase.editFavorite(_sendModel.favoritesId, walletAddress.value, favoriteName.value).then((value) {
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
      final AddToFavouriteCompletionEvent event = AddToFavouriteCompletionEvent(item: model, isEdit: true);
      RxEventBus.getInstance().postEvent(event);
    }, onError: (error) => {sendErrorMessage(error)});
  }

  @override
  void onClose() {
    addressController.dispose();
    favoriteNameController.dispose();
    super.onClose();
  }

  void _setAddressAndName(SendModel e) {
     addressController.text = e.publicKey;
     favoriteNameController.text = e.favoritesName;
    addressUpdateText(addressController.text);
    favoriteNameUpdateText(favoriteNameController.text);
  }

}
