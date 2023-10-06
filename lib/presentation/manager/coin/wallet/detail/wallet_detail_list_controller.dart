import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/components/mixin/scroll_controller_mixin.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/base_coin_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/16
/// Time: 11:19 오전
class WalletDetailListController extends BaseCoinGetXController with ScrollControllerMixIn implements OnEventListener<WalletItemModel> {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final RxList<TransactionModel> list = RxList<TransactionModel>();
  final RxString solScanUrl = RxString('');
  final RxString timeStamp = RxString('');
  final RxString nickName = RxString('');
  final RxString publicKey = RxString('');
  final RxBool showTopButton = RxBool(false);
  final RxBool isNextSearch = RxBool(true);

  @override
  List<BaseUseCase> creationUseCase() {
    return [_walletsUseCase];
  }

  @override
  void onInit() {
    super.onInit();
    registerListScrollController(ScrollController());
    setListScrollController(getScrollController(), () {
      if (isNextSearch.value) {
        getDetailList(cursor: list.last.signature);
      }
    }, animated: showTopButton, animatedOffSet: 400);
    RxEventBus.getInstance().oneEventRegisterListener(this);
  }

  getDetailList({String cursor = ''}) async {
    if (walletItem.value.publicKey.isNotEmpty) {
      final String account = walletItem.value.publicKey;
      if (cursor.isEmpty) {
        list.clear();
      }
      const pageSize = 5;
      final List<TransactionModel> tempList = await _walletsUseCase.getTransactions(
          account: account,
          size: pageSize,
          cursor: cursor,
          error: (error) {
            sendErrorMessage(error);
          });
      isNextSearch.value = pageSize <= tempList.length;
      list.addAll(tempList);
    }
  }

  @override
  void onEvent(WalletItemModel e) {
    walletItem.value = e;
    setCurrencyWalletItem(e);
    getDetailList();
  }

  bool isTransactionIng(String itemName) {
    if (itemName == Lang.current.complete) {
      return false;
    }
    final TransactionType type = TransactionType.values.where((element) => element.text == itemName).first;
    switch (type) {
      case TransactionType.inbound:
      case TransactionType.outbound:
      case TransactionType.fee:
      case TransactionType.unknown:
      case TransactionType.error:
        return false;
      case TransactionType.incoming:
      case TransactionType.outing:
        return true;
    }
  }

  Color transactionColor(String itemName) {
    if (itemName == Lang.current.complete) {
      return const Color.fromARGB(255, 165, 165, 165);
    }
    final TransactionType type = TransactionType.values.where((element) => element.text == itemName).first;
    switch (type) {
      case TransactionType.inbound:
      case TransactionType.outbound:
      case TransactionType.fee:
        return const Color.fromARGB(255, 165, 165, 165);
      case TransactionType.incoming:
      case TransactionType.outing:
        return const Color.fromARGB(255, 92, 92, 92);
      case TransactionType.unknown:
      case TransactionType.error:
        return const Color.fromARGB(255, 241, 0, 0);
    }
  }

  void isCertifiedCheck(Function(bool isCertified) item) async {
    final LocalSaveUseCase useCase = LocalSaveUseCase();
    var isCertified = await useCase.loadIsCertified();
    item(isCertified);
  }

  void topClickButton() {
    getScrollController()?.animateTo(0, duration: const Duration(milliseconds: 500), curve: Curves.linear);
  }
}
