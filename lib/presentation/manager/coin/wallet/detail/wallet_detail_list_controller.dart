import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/transaction_info_model.dart';
import 'package:staika_app/data/models/wallet_info_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/common/number_format.dart';
import 'package:staika_app/presentation/components/mixin/scroll_controller_mixin.dart';
import 'package:staika_app/presentation/manager/coin/wallet/base_coin_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/16
/// Time: 11:19 오전
class WalletDetailController extends BaseCoinGetXController with ScrollControllerMixin implements OnEventListener<WalletInfoModel> {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final RxList<TransactionInfoModel> transactionList = RxList<TransactionInfoModel>();
  final RxString solScanUrl = RxString('');
  final RxString timeStamp = RxString('');
  final RxString nickName = RxString('');
  final RxString publicKey = RxString('');
  final RxBool showTopButton = RxBool(false);
  final RxInt page = RxInt(0);
  final ScrollController scrollController = ScrollController();

  final Rx<UpdateWalletEvent> _updateWalletEvent = Rx(UpdateWalletEvent(wallet: WalletInfoModel()));
  late OnEventWalletItemUpdated _onEventWalletItemUpdated;

  @override
  List<BaseUseCase> creationUseCase() {
    return [_walletsUseCase];
  }

  @override
  void onInit() {
    super.onInit();
    RxEventBus.getInstance().oneEventRegisterListener<WalletInfoModel>(this);
    _onEventWalletItemUpdated = OnEventWalletItemUpdated(_updateWalletEvent);

    addStreamSubscription('_updateWalletEvent', _updateWalletEvent.listen((value) {
      walletItem.value = value.wallet;
    }));

    scrollController.addListener(() async {
      ScrollPosition scrollPosition = scrollController.position;
      // if (scrollPosition.pixels >= 300) {
      //   showTopButton.value = true;
      // } else if (scrollPosition.pixels < 300) {
      //   showTopButton.value = false;
      // }

      if (scrollPosition.pixels != 0 && scrollPosition.atEdge) {
        if (transactionList.length % 10 == 0) {
          page.value += 1;
          await getTransactionList(page.value);
        }
      }
    });
  }

  @override
  void onClose() {
    _onEventWalletItemUpdated.unRegisterListener();
    scrollController.dispose();
    super.onClose();
  }

  Future<void> refreshTransactionList() async {
    RxEventBus.getInstance().postEvent(RefreshWalletEvent(wallet: walletItem.value!));
    page.value = 0;
    getTransactionList(0);
  }

  Future<void> getTransactionList(int page) async {
    await _walletsUseCase.getTransactionHistoryList(walletItem.value!.symbol!, page, 50, (error) {
      if (error['status'] == 520) {
        sendErrorMessage(error['errorCode']);
        return;
      }
      sendErrorMessage(error['errorMessage']);
    }).then((List<TransactionInfoModel> transactionHistory) {
      if (page == 0) {
        transactionList.clear();
      }
      transactionList.addAll(transactionHistory);
    });
  }

  @override
  void onEvent(WalletInfoModel walletInfo) {
    walletItem.value = walletInfo;
    RxEventBus.getInstance().postEvent(RefreshWalletEvent(wallet: walletInfo));
    page.value = 0;
    getTransactionList(page.value);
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

  String geTransactionAmountString(TransactionInfoModel transaction) {
    if (transaction.type == 'FEE') {
      return '${transaction.uiFeeString} ${transaction.feeSymbol}';
    }
    return '${NumberFormatUtil.removeTrailingZero(transaction.uiAmountString ?? '0')} ${transaction.symbol}';
  }

  String geTransactionAddress(TransactionInfoModel transaction) {
    String address;
    if (transaction.type == 'IN') {
      address = transaction.fromPublicKey!;
    } else {
      address = transaction.toPublicKey!;
    }
    return address.length < 10 ? 'UNKNOWN' : address;
  }

  void topClickButton() {
    getScrollController()?.animateTo(0, duration: const Duration(milliseconds: 500), curve: Curves.linear);
  }

  void moveToSend() async {
    RxEventBus.getInstance().postEvent(walletItem.value);
    Get.toNamed(Routes.coinSend, arguments: {'isNft': false});
  }
}
