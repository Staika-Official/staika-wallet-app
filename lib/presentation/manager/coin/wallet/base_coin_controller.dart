import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/presentation/common/number_format.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/25
/// Time: 1:59 오후
abstract class BaseCoinGetXController extends BaseGetXController {
  RxInt get currencyIndex {
    print(RxInt(Currency.values.indexOf(currency.value)).value);
    return RxInt(Currency.values.indexOf(currency.value));
  }

  RxString get currencyString {
    return RxString(currency.value == Currency.krw ? '₩' : '\$');
  }

  RxString get currencyStringUI {
    return RxString(currency.value == Currency.krw ? '원' : '달러');
  }

  final RxString increaseValue = RxString('');
  final RxString marketCapDateTimeUI = RxString('');
  final RxString logoUrl = RxString('');
  final RxString tokenName = RxString('');
  final RxString symbol = RxString('');
  final RxString priceUI = RxString('');
  final RxString price = RxString('');
  final RxString amountUI = RxString('');
  final RxBool isPriceInfo = RxBool(false);
  final RxString onePriceUI = RxString('');
  final Rx<Color> increaseColor = Rx(Colors.blueAccent);
  final Rx<Currency> currency = Rx(Currency.krw);
  final Rx<WalletItemModel> walletItem = Rx(WalletItemModel(priceInfo: [], solPriceInfo: []));

  void setWalletItemModel(WalletItemModel model) {
    walletItem.value = model;
    print('currency: ${currency.value}');
    print('wallet: ${walletItem.value.currency}');
    logoUrl.value = _getLogoUrl(walletItem.value);
    tokenName.value = _getTokenName(walletItem.value);
    isPriceInfo.value = _isPriceInfo(walletItem.value);
    onePriceUI.value = _getOnePriceUI(walletItem.value);
    increaseValue.value = _getIncrease(walletItem.value);
    amountUI.value = _getAmount(walletItem.value);
    increaseColor.value = _getIncreaseColor(walletItem.value);
    priceUI.value = _getPriceUI(walletItem.value);
    price.value = _getPrice(walletItem.value);
    marketCapDateTimeUI.value = _getMarketCapDateTime(walletItem.value);
    symbol.value = _getSymbol(walletItem.value);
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

  String _getAmount(WalletItemModel item) {
    return item.balance.uiAmountString;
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
    return _isPriceInfo(item) ? '${currencyString.value} ${NumberFormatUtil.getNumberToWon(item.priceInfo[currencyIndex.value].price * double.parse(amountUI.value), 4)}' : '${currencyString.value} 0';
  }

  String _getPrice(WalletItemModel item) {
    return _isPriceInfo(item) ? '${item.priceInfo[currencyIndex.value].price}' : '0';
  }
}
