import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/send_usecase.dart';
import 'package:staika_app/presentation/components/mixin/keyboard_visibility_mixin.dart';
import 'package:staika_app/presentation/components/mixin/scroll_controller_mixin.dart';
import 'package:staika_app/presentation/manager/coin/wallet/send/select_favorite_imp.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class FavouriteController extends BaseGetXController with KeyboardVisibilityMixin, ScrollControllerMixIn, GetSingleTickerProviderStateMixin implements SelectFavoriteImp<SendModel> {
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
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_sendUseCase);
  }

  @override
  void onInit() {
    keyboardSubscription = initKeyboardVisibilityListener(isKeyboardVisible);
    super.onInit();
    listScrollController = ScrollController();
    setListScrollController(listScrollController!, () => searchMember(cursorAddress: friends.last.publicKey, cursorNickname: friends.last.nickname));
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
  selectFavorite(SendModel item) {
    friends.value = _sendUseCase.selectFavorite(friends, item);
    return;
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

  getFavoriteList() async {
    friends.value = await _sendUseCase.getFavoriteList();
  }

  searchMember({String cursorAddress = "", String cursorNickname = ""}) async {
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
    if (searchList.isEmpty) {
      searchList.value = await _sendUseCase.searchMember(cursorAddress: cursorAddress, cursorNickname: cursorNickname, keyWord: searchKeyword.value);
    } else {
      List<SendModel> list = await _sendUseCase.searchMember(cursorAddress: cursorAddress, cursorNickname: cursorNickname, keyWord: searchKeyword.value);
      searchList.addAll(list);
    }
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
    friends.value = [];
  }

  void addToFavourite() async {
    friends.value = await _sendUseCase.refreshFavouriteList(walletAddress.value, favouriteName.value);
    Get.back();
  }
}
