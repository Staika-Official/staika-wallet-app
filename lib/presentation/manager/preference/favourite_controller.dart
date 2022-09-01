import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/send_usecase.dart';
import 'package:staika_app/presentation/components/mixin/base_view_mixin.dart';
import 'package:staika_app/presentation/components/mixin/keyboard_visibility_mixin.dart';
import 'package:staika_app/presentation/components/mixin/scroll_controller_mixin.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/select_favorite_imp.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class FavouriteController extends BaseGetXController
    with KeyboardVisibilityMixin, ScrollControllerMixIn, GetSingleTickerProviderStateMixin
    implements SelectFavoriteImp<SendModel> {
  final SendUseCase _sendUseCase = SendUseCase();
  final RxList<SendModel> friends = List<SendModel>.empty().obs;
  final RxList<SendModel> searchList = List<SendModel>.empty().obs;
  final RxString searchKeyword = RxString('');
  final RxInt activeTabIndex = 0.obs;
  final RxString favouriteName = ''.obs;
  final RxString walletAddress = ''.obs;
  final RxBool isKeyboardVisible = false.obs;
  final TextEditingController searchEditingController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController favouriteNameController = TextEditingController();
  late final TabController tabController = TabController(length: 2, vsync: this);
  final RxBool isSelected = RxBool(false);

  @override
  List<BaseUseCase> creationUseCase() {
    return [_sendUseCase];
  }

  @override
  void onInit() {
    registerKeyboardSubscription(initKeyboardVisibilityListener(isKeyboardVisible));
    super.onInit();
    registerListScrollController(ScrollController());
    setListScrollController(
        getScrollController(),
        () => searchMember(
            cursorAddress: friends.last.publicKey, cursorNickname: friends.last.nickname));
    getFavoriteList();
  }

  @override
  selectMember(SendModel member) {
    activeTabIndex.value = 1;
    tabController.animateTo(1);
    addressController.text = member.publicKey;
    walletAddress.value = member.publicKey;
    favouriteNameController.clear();
    favouriteName.value = '';
    return;
  }

  @override
  selectFavorite(SendModel item) async {
    _sendUseCase.selectFavorite(friends, item).then((value) {
      friends.value = value;
      if (searchKeyword.value.isNotEmpty && searchKeyword.value.length >= 3) {
        searchMember();
      }
    }, onError: (error) => sendErrorMessage(error));
  }

  void switchTab(index) {
    if (index == 1) {
      favouriteName.value = '';
      favouriteNameController.clear();
      walletAddress.value = '';
      addressController.clear();
    }
    activeTabIndex.value = index;
  }

  getFavoriteList() {
    _sendUseCase
        .getFavoriteList()
        .then((value) => friends.value = value, onError: (error) => sendErrorMessage(error));
  }

  searchMember({String cursorAddress = "", String cursorNickname = "", Function(String message)? errorMessage}) async {
    if (searchKeyword.value.isEmpty || searchKeyword.value.length < 3) {
      if (errorMessage != null) {
        errorMessage('3자 이상 입력해주세요');
      }
      return;
    }
    _sendUseCase
        .searchMember(
            cursorAddress: cursorAddress,
            cursorNickname: cursorNickname,
            keyWord: searchKeyword.value)
        .then((value) => searchList.value = value, onError: (error) => sendErrorMessage(error));
  }

  updateText(String text, RxString target) {
    target.value = text;
  }

  void clearText() {
    searchEditingController.clear();
  }

  void resetForm() {
    searchEditingController.clear();
    favouriteNameController.clear();
    addressController.clear();
    tabController.index = 0;
    activeTabIndex.value = 0;
    searchList.value = [];
  }

  void addToFavourite() async {
    _sendUseCase.refreshFavouriteList(walletAddress.value, favouriteName.value).then((value) {
      friends.value = value;
      Get.back();
    }, onError: (error) => sendErrorMessage(error));
  }
}
