import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/presentation/common/number_format.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/25
/// Time: 1:59 오후
abstract class BaseCoinGetXController extends BaseGetXController {
  RxInt get currencyIndex {
    return RxInt(Currency.values.indexOf(currency.value));
  }

  RxString get currencyString {
    return RxString(currency.value == Currency.krw ? '₩' : '\$');
  }

  RxString getCurrencyStringUI(amount) {
    return RxString(currency.value == Currency.krw ? Lang.current.currency_won : Lang.current.currency_dollar(amount));
  }

  final RxString increaseValue = RxString('');
  final RxString marketCapDateTimeUI = RxString('');
  final RxString logoUrl = RxString('');
  final RxString tokenName = RxString('');
  final RxString symbol = RxString('');
  final RxString priceUI = RxString('');
  final RxString price = RxString('');
  final RxString amountUI = RxString('');
  final RxString amountTakeFee = RxString('');
  final RxString amountTakeFeeUI = RxString('');
  final RxBool isPriceInfo = RxBool(false);
  final RxString onePriceUI = RxString('');
  final Rx<Color> increaseColor = Rx(Colors.blueAccent);
  final Rx<Currency> currency = Rx(Currency.krw);
  final Rx<WalletItemModel> walletItem = Rx(WalletItemModel(priceInfo: [], solPriceInfo: []));

  void setWalletItemModel(WalletItemModel model) {
    walletItem.value = model;
    logoUrl.value = _getLogoUrl(model);
    tokenName.value = _getTokenName(model);
    isPriceInfo.value = _isPriceInfo(model);
    onePriceUI.value = _getOnePriceUI(model);
    increaseValue.value = _getIncrease(model);
    amountUI.value = _getAmount(model);
    increaseColor.value = _getIncreaseColor(model);
    priceUI.value = _getPriceUI(model);
    amountTakeFee.value = _getAmountTakeFee(model);
    amountTakeFeeUI.value = NumberFormatUtil.getNumberToCommaFromDecimals(_getAmountTakeFee(model), model.tokenInfo.decimals);
    price.value = _getPrice(model);
    marketCapDateTimeUI.value = _getMarketCapDateTime(model);
    symbol.value = _getSymbol(model);
    addRxItems([walletItem, logoUrl, tokenName, isPriceInfo, onePriceUI, increaseValue, amountUI, increaseColor, priceUI, amountTakeFee, amountTakeFeeUI, price, marketCapDateTimeUI, symbol]);
  }

  void setCurrencyWalletItem(WalletItemModel model) {
    currency.value = model.currency;
    setWalletItemModel(model);
  }

  void setCurrency(Currency currency) {
    this.currency.value = currency;
    walletItem.value.currency = currency;
  }

  String getPriorityRecipientType(SendModel sendModel) {
    switch (sendModel.whereType) {
      case WhereFromSelectMemberType.none:
        return '';
      case WhereFromSelectMemberType.memberSearch:
        return sendModel.nickname;
      case WhereFromSelectMemberType.recent:
        return sendModel.favoritesName.isNotEmpty ? sendModel.favoritesName : sendModel.nickname;
      case WhereFromSelectMemberType.favorite:
        return sendModel.favoritesName;
      case WhereFromSelectMemberType.address:
        return sendModel.publicKey;
    }
  }

  String _getMarketCapDateTime(WalletItemModel item) {
    return _isPriceInfo(item) ? '${item.priceInfo[currencyIndex.value].marketCapDateTimeUI} (CoinMarketCap)' : '';
  }

  String _getAmountTakeFee(WalletItemModel item) {
    if (item.balance.uiAmountString == '0' || double.parse(item.balance.uiAmountString) - 0.000005 < 0) {
      return item.balance.uiAmountString;
    }
    var takeFee = _isEZT(item) ? double.parse(item.balance.uiAmountString) : double.parse(item.balance.uiAmountString) - 0.000005;
    return takeFee.toStringAsFixed(item.tokenInfo.decimals);
  }

  bool _isEZT(WalletItemModel item) {
    final String symbol = item.tokenInfo.symbol;
    return symbol == TokenType.ezt.tokenName || symbol == TokenType.stik.tokenName;
  }

  String _getAmount(WalletItemModel item) {
    if (item.balance.amount == 0) {
      return '0';
    }
    return NumberFormatUtil.getNumberToCommaFromDecimals(item.balance.amount.toString(), item.tokenInfo.decimals);
  }

  String _getLogoUrl(WalletItemModel item) {
    return item.tokenInfo.logoUrl;
  }

  String _getTokenName(WalletItemModel item) {
    return item.tokenInfo.name;
  }

  bool _isPriceInfo(WalletItemModel item) {
    return item.priceInfo.isNotEmpty;
  }

  String _getSymbol(WalletItemModel item) {
    return item.tokenInfo.symbol;
  }

  String _getOnePriceUI(WalletItemModel item) {
    return _isPriceInfo(item) ? '1${item.tokenInfo.symbol} = ${currencyString.value}${item.priceInfo[currencyIndex.value].priceUI}' : ' $currencyString 0';
  }

  String _getIncrease(WalletItemModel item) {
    return _isPriceInfo(item)
        ? '${item.priceInfo[currencyIndex.value].isUp ? "+${item.priceInfo[currencyIndex.value].percentChange1hUI}" : item.priceInfo[currencyIndex.value].percentChange1hUI}%${item.priceInfo[currencyIndex.value].isUp ? '▲' : '▼'}'
        : '';
  }

  Color _getIncreaseColor(WalletItemModel item) {
    return _isPriceInfo(item)
        ? item.priceInfo[currencyIndex.value].isUp
            ? const Color.fromARGB(255, 232, 0, 0)
            : Colors.blueAccent
        : Colors.blueAccent;
  }

  String _getPriceUI(WalletItemModel item) {
    return _isPriceInfo(item)
        ? '${currencyString.value} ${NumberFormatUtil.getNumberToCommaFromCurrency(item.priceInfo[currencyIndex.value].price * double.parse(NumberFormatUtil.getDecimalNumber(item.balance.amount, item.tokenInfo.decimals)), currency.value)}'
        : '${currencyString.value} 0';
  }

  String _getPrice(WalletItemModel item) {
    return _isPriceInfo(item) ? '${item.priceInfo[currencyIndex.value].price}' : '0';
  }
}
