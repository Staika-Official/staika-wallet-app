import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/nft_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/components/mixin/scroll_controller_mixin.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class NftListController extends BaseGetXController with ScrollControllerMixin {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final RxList<NftModel> nftList = RxList<NftModel>.empty();
  final RxBool showTopButton = RxBool(false);
  final RxBool isShowToTopButton = RxBool(false);
  final ScrollController scrollController = ScrollController();

  @override
  List<BaseUseCase> creationUseCase() {
    return [_walletsUseCase];
  }

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(() async {
      ScrollPosition scrollPosition = scrollController.position;
      if (scrollPosition.pixels >= 300) {
        isShowToTopButton.value = true;
      } else if (scrollPosition.pixels < 300) {
        isShowToTopButton.value = false;
      }
    });

    getNftList();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  Future<void> getNftList() async {
    try {
      List<NftModel> list = await _walletsUseCase.getNftList();
      if (nftList.isNotEmpty) nftList.clear();
      nftList.addAll(list);
    } catch (e) {
      sendErrorMessage(e.toString());
    }
  }

  void topClickButton() {
    getScrollController()?.animateTo(0, duration: const Duration(milliseconds: 200), curve: Curves.linear);
  }
}
