import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/entity/wallet_fee_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/common/number_format.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/base_coin_controller.dart';

class SendCoinCompletionController extends BaseCoinGetXController implements OnEventListener<PriceEvent> {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  Rx<PriceEvent> priceEvent =
      Rx(PriceEvent(secretKey: '', sendModel: SendModel(), itemModel: WalletItemModel(priceInfo: <PriceInfoModel>[], solPriceInfo: <PriceInfoModel>[]), feeEntity: const WalletFeeEntity()));
  RxBool finishNetwork = RxBool(false);
  RxString resultMessage = RxString('전송중');
  Rx<Color> resultColor = Rx(Colors.black);
  RxString animationSrc = RxString('assets/images/coin_success.json');
  RxString address = RxString('');
  RxString sendFee = RxString('');
  RxString makeFee = RxString('');
  RxString remainBalance = RxString('');
  RxString remainBalanceCurrency = RxString('');
  RxString remainSolBalance = RxString('');
  RxString remainSolBalanceCurrency = RxString('');
  RxString sendCoin = RxString('');
  RxString errorMessage = RxString('');

  @override
  onInit() {
    super.onInit();
    RxEventBus.getInstance().oneEventRegisterListener(this);
  }

  @override
  List<BaseUseCase> creationUseCase() {
    return [_walletsUseCase];
  }

  sendTransfer({required String account, required String destination, required String secretKey, required double amount}) async {
    _walletsUseCase.postTransfer(account: account, destination: destination, password: secretKey, amount: amount).then((value) {
      finishNetwork.value = true;
      resultMessage.value = Lang.current.send_request_success;
      resultColor.value = Colors.black;
    }, onError: (error) {
      finishNetwork.value = true;
      animationSrc.value = 'assets/images/coin_failed.json';
      resultMessage.value = Lang.current.send_request_fail;
      resultColor.value = Colors.red;
      errorMessage.value = error;
    });
  }

  String _isSol() {
    final String symbol = priceEvent.value.itemModel.tokenInfo.symbol;
    return symbol == TokenType.sol.tokenName || symbol == TokenType.ezt.tokenName || symbol == TokenType.stik.tokenName ? TokenType.sol.tokenName : symbol;
  }

  _setUIData() {
    address.value = getPriorityRecipientType(priceEvent.value.sendModel);

    sendFee.value = "${priceEvent.value.feeEntity.fee.uiAmountString} ${_isSol()}";
    var uiAmountString = priceEvent.value.feeEntity.destination.uiAmountString;
    makeFee.value = uiAmountString.isEmpty ? '' : '$uiAmountString ${_isSol()}';

    TokenType tokenType = TokenType.values.where((element) => element.tokenName == priceEvent.value.itemModel.tokenInfo.symbol).last;
    double remainBalD = 0.0;
    switch (tokenType) {
      case TokenType.sol:
        remainBalD = (double.parse(priceEvent.value.itemModel.balance.uiAmountString) - (priceEvent.value.amount + double.parse(priceEvent.value.feeEntity.feeSumUI)));
        remainBalance.value = '${remainBalD.toStringAsFixed(4)} ${tokenType.tokenName}';
        break;
      case TokenType.ezt:
      case TokenType.stik:
        remainBalD = (double.parse(priceEvent.value.itemModel.balance.uiAmountString) - priceEvent.value.amount);
        remainBalance.value = '${remainBalD.toStringAsFixed(4)} ${tokenType.tokenName}';

        double remainSolBalanceD = (double.parse(priceEvent.value.itemModel.solBalance.uiAmountString) - double.parse(priceEvent.value.feeEntity.feeSumUI));
        final double tempPrice = priceEvent.value.itemModel.solPriceInfo.isNotEmpty ? priceEvent.value.itemModel.solPriceInfo[currencyIndex.value].price : 0;

        remainSolBalanceCurrency.value = '≈ ${currencyString.value} '
            '${NumberFormatUtil.getNumberToCommaFromCurrency(remainSolBalanceD * tempPrice, currency.value)}';

        remainSolBalance.value = '${NumberFormatUtil.getNumberToCommaFromDecimals('$remainSolBalanceD', priceEvent.value.itemModel.tokenInfo.decimals)} ${TokenType.sol.tokenName}';
        break;
    }
    final double tempPrice = priceEvent.value.itemModel.priceInfo.isNotEmpty ? priceEvent.value.itemModel.priceInfo[currencyIndex.value].price : 0;

    remainBalanceCurrency.value = '≈ ${currencyString.value} '
        '${NumberFormatUtil.getNumberToCommaFromCurrency(remainBalD * tempPrice, currency.value)}';
  }

  @override
  void onEvent(PriceEvent e) {
    setCurrencyWalletItem(e.itemModel);
    priceEvent.value = e;
    sendCoin.value = priceEvent.value.amount.toString();
    _setUIData();
    if (priceEvent.value.amount.toString().contains('e')) {
      sendCoin.value = priceEvent.value.amount.toStringAsFixed(int.parse(priceEvent.value.amount.toString().characters.last));
    }

    sendTransfer(account: priceEvent.value.itemModel.publicKey, destination: priceEvent.value.sendModel.publicKey, secretKey: priceEvent.value.secretKey, amount: priceEvent.value.amount);
  }

  completionButtonClick() {
    final SendCoinCompletionEvent event = SendCoinCompletionEvent();
    RxEventBus.getInstance().postEvent(event);
    Get.until((route) => Get.currentRoute == Routes.coinList);
  }
}
