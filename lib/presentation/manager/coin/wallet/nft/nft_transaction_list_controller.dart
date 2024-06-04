import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/models/wallet_nft_transactions_list_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/components/mixin/scroll_controller_mixin.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class NftTransactionListController extends BaseGetXController with ScrollControllerMixin {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final Rxn<WalletNftTransactionsListModel> nftTransactionsList = Rxn(null);
  final RxBool showTopButton = RxBool(false);

  final RxBool isNextSearch = RxBool(true);

  @override
  List<BaseUseCase> creationUseCase() {
    return [_walletsUseCase];
  }

  @override
  void onInit() async {
    super.onInit();
    await getNftTransactionsList();
    registerListScrollController(ScrollController());
    setListScrollController(getScrollController(), () {
      ScrollPosition scrollPosition = getScrollController()!.position;

      if (scrollPosition.userScrollDirection == ScrollDirection.reverse && scrollPosition.extentAfter < 10 && nftTransactionsList.value!.hasNext) {
        updateNftTransactionsList(nftTransactionsList.value!.cursor);
      }
    });
  }

  Future<void> getNftTransactionsList() async {
    try {
      nftTransactionsList.value = await _walletsUseCase.getNftTransactionsList(null);
    } catch (e) {
      sendErrorMessage(e as String);
    }
  }

  Future<void> updateNftTransactionsList(String? cursor) async {
    if (nftTransactionsList.value!.hasNext) {
      try {
        WalletNftTransactionsListModel newList = await _walletsUseCase.getNftTransactionsList(cursor);
        nftTransactionsList.value!.hasNext = newList.hasNext;
        nftTransactionsList.value!.cursor = newList.cursor;
        nftTransactionsList.value!.transactions.addAll(newList.transactions);
        nftTransactionsList.refresh();
      } catch (e) {
        sendErrorMessage(e as String);
      }
    }
  }

  String getTransactionImagePath(String type) {
    switch (type) {
      case 'IN':
        return TransactionType.inbound.imagePath;
      case 'OUT':
        return TransactionType.outbound.imagePath;
      case 'FEE':
        return TransactionType.fee.imagePath;
      default:
        return TransactionType.inbound.imagePath;
    }
  }

  String getTransactionTypeText(String type) {
    switch (type) {
      case 'IN':
        return TransactionType.inbound.text;
      case 'OUT':
        return TransactionType.outbound.text;
      case 'FEE':
        return TransactionType.fee.text;
      default:
        return TransactionType.inbound.text;
    }
  }
}
