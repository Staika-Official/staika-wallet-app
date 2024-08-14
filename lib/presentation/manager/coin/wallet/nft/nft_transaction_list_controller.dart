import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/models/wallet_nft_transactions_list_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/components/mixin/scroll_controller_mixin.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class NftTransactionListController extends BaseGetXController with ScrollControllerMixin {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final RxList<NftTransaction> nftTransactions = RxList.empty();
  final RxBool showTopButton = RxBool(false);
  final RxInt page = RxInt(0);
  final RxBool isNextSearch = RxBool(true);
  final ScrollController scrollController = ScrollController();

  @override
  List<BaseUseCase> creationUseCase() {
    return [_walletsUseCase];
  }

  @override
  void onInit() async {
    super.onInit();
    await getNftTransactionsList(page.value);
    scrollController.addListener(() async {
      ScrollPosition scrollPosition = scrollController.position;
      if (scrollPosition.pixels != 0 && scrollPosition.atEdge) {
        if (nftTransactions.length % 10 == 0) {
          page.value += 1;
          await getNftTransactionsList(page.value);
        }
      }
    });
    // registerListScrollController(ScrollController());
    // setListScrollController(getScrollController(), () {
    //
    //   print(scrollPosition);
    // });
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  Future<void> getNftTransactionsList(int page) async {
    try {
      List<NftTransaction> transactions = await _walletsUseCase.getNftTransactionsList(page);
      if (nftTransactions.isNotEmpty && page == 0) nftTransactions.clear();
      nftTransactions.addAll(transactions);
      nftTransactions.refresh();
    } catch (e) {
      sendErrorMessage(e as String);
    }
  }
  //
  // Future<void> updateNftTransactionsList(String? cursor) async {
  //   if (nftTransactionsList.value!.hasNext) {
  //     try {
  //       WalletNftTransactionsListModel newList = await _walletsUseCase.getNftTransactionsList(cursor);
  //       nftTransactionsList.value!.hasNext = newList.hasNext;
  //       nftTransactionsList.value!.cursor = newList.cursor;
  //       nftTransactionsList.value!.transactions.addAll(newList.transactions);
  //       nftTransactionsList.refresh();
  //     } catch (e) {
  //       sendErrorMessage(e as String);
  //     }
  //   }
  // }

  String getTransactionImagePath(String type) {
    switch (type) {
      case 'IN':
        return TransactionType.inbound.imagePath;
      case 'OUT':
        return TransactionType.outbound.imagePath;
      case 'FEE':
        return TransactionType.fee.imagePath;
      case 'MINT':
        return TransactionType.mint.imagePath;
      case 'BURN':
        return TransactionType.burn.imagePath;
      case 'UNKNOWN':
        return TransactionType.unknown.imagePath;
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
      case 'MINT':
        return TransactionType.mint.text;
      case 'BURN':
        return TransactionType.burn.text;
      case 'UNKNOWN':
        return TransactionType.unknown.text;
      default:
        return TransactionType.inbound.text;
    }
  }
}
