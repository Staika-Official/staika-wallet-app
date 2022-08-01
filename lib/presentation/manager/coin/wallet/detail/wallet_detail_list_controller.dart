import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/components/mixin/scroll_controller_mixin.dart';
import 'package:staika_app/presentation/manager/coin/wallet/base_coin_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/16
/// Time: 11:19 오전
class WalletDetailListController extends BaseCoinGetXController with ScrollControllerMixIn
    implements OnEventListener<WalletItemModel> {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final RxList<TransactionModel> list = RxList<TransactionModel>();
  final RxString solScanUrl = RxString('');
  final RxString timeStamp = RxString('');
  final RxString nickName = RxString('');
  final RxString publicKey = RxString('');
  final RxBool showTopButton = RxBool(false);


  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_walletsUseCase);
  }

  @override
  void onInit() {
    super.onInit();
    listScrollController = ScrollController();
    setListScrollController(
        listScrollController!, () => _getDetailList(cursor: list.last.signature),
        animated: showTopButton, animatedOffSet: 400);
    RxEventBus.getInstance().oneEventRegisterListener(this);
  }

  _getDetailList({String cursor = ''}) async {
    if (walletItem.value.publicKey.isNotEmpty) {
      final String account = walletItem.value.publicKey;
      if (list.isEmpty) {
        list.value =
        await _walletsUseCase.getTransactions(account: account, cursor: cursor, error: (error) {
          sendErrorMessage(error);
        });
      } else {
        List<TransactionModel> tempList = await _walletsUseCase.getTransactions(
            account: account, cursor: cursor, error: (error) {
          sendErrorMessage(error);
        });
        list.addAll(tempList);
      }
    }
  }

  @override
  void onEvent(WalletItemModel e) {
    walletItem.value = e;
    setCurrencyString(walletItem.value.currencyType);
    setWalletItemModel(walletItem.value);
    _getDetailList();
  }

  void isCertifiedCheck(Function(bool isCertified) item) async {
    final LocalSaveUseCase useCase = LocalSaveUseCase();
    var isCertified = await useCase.loadIsCertified();
    item(isCertified);
  }

  void topClickButton() {
    listScrollController?.animateTo(
        0, duration: const Duration(milliseconds: 500), curve: Curves.linear);
  }
}