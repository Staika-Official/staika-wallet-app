import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/quote_info_model.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_info_model.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/common/number_format.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/25
/// Time: 1:59 오후
abstract class BaseCoinGetXController extends BaseGetXController {
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();
  late OnEventCurrency _eventCurrency;
  final Rx<Currency> appCurrencySetting = Get.locale?.languageCode == 'ko' ? Rx(Currency.krw) : Rx(Currency.usd);
  RxInt get currencyIndex {
    return RxInt(Currency.values.indexOf(appCurrencySetting.value));
  }

  RxString get currencyString {
    return RxString(appCurrencySetting.value == Currency.krw ? '₩' : '\$');
  }

  RxString getCurrencyStringUI(amount) {
    return RxString(appCurrencySetting.value == Currency.krw ? Lang.current.currency_won : Lang.current.currency_dollar(amount));
  }

  final Rxn<WalletInfoModel> walletItem = Rxn();

  @override
  void onInit() async {
    _eventCurrency = OnEventCurrency(appCurrencySetting);
    ever(appCurrencySetting, (Currency value) {
      appCurrencySetting.value = value;
    });
    appCurrencySetting.value = await _localSaveUseCase.loadDisplayCurrency();
    super.onInit();
  }

  @override
  void onClose() {
    _eventCurrency.unRegisterListener();
    super.onClose();
  }

  String getPriorityRecipientType(SendModel sendModel) {
    switch (sendModel.whereType) {
      case WhereFromSelectMemberType.none:
        return '';
      case WhereFromSelectMemberType.memberSearch:
        return sendModel.nickname;
      case WhereFromSelectMemberType.recent:
        return sendModel.favoriteId != null
            ? sendModel.favoriteName!
            : sendModel.nickname == ""
                ? sendModel.publicKey
                : sendModel.nickname;
      case WhereFromSelectMemberType.favorite:
        return sendModel.favoriteName!;
      case WhereFromSelectMemberType.address:
        return sendModel.publicKey;
    }
  }

  QuoteInfoModel _getActiveQuote(WalletInfoModel wallet) {
    return wallet.quotes!.singleWhere((quote) => quote.currency == appCurrencySetting.value.name.toUpperCase());
  }

  String getPercentageChange(WalletInfoModel? wallet) {
    if (wallet == null) return '';
    QuoteInfoModel activeQuote = _getActiveQuote(wallet);
    return NumberFormatUtil.formatDecimalPlaces(activeQuote.percentChange1h ?? 0, 2, roundType: RoundType.floor);
  }

  String getQuoteTime(WalletInfoModel? wallet) {
    if (wallet == null) return '';
    QuoteInfoModel activeQuote = _getActiveQuote(wallet);
    return '${NumberFormatUtil.formatDate(activeQuote.lastUpdated)} (CoinMarketCap)';
  }

  String getUpDownCaret(WalletInfoModel? wallet) {
    if (wallet == null) return '';
    QuoteInfoModel activeQuote = _getActiveQuote(wallet);
    return (activeQuote.percentChange1h ?? 0) > 0 ? '▲' : '▼';
  }

  Color getColor(WalletInfoModel? wallet) {
    if (wallet == null) return Colors.blueAccent;
    QuoteInfoModel activeQuote = _getActiveQuote(wallet);
    return (activeQuote.percentChange1h ?? 0) > 0 ? const Color.fromARGB(255, 232, 0, 0) : Colors.blueAccent;
  }

  String getOneTokenPriceString(WalletInfoModel? wallet) {
    if (wallet == null) return '';
    QuoteInfoModel activeQuote = _getActiveQuote(wallet);
    return '1${walletItem.value!.symbol!} = ${currencyString.value}${NumberFormatUtil.getNumberToCommaFromCurrency(activeQuote.price!, appCurrencySetting.value)}';
  }

  String getOneTokenPrice(WalletInfoModel? wallet) {
    if (wallet == null) return '';
    QuoteInfoModel activeQuote = _getActiveQuote(wallet);
    return NumberFormatUtil.getNumberToCommaFromCurrency(activeQuote.price!, appCurrencySetting.value);
  }

  String getWalletValue(WalletInfoModel? wallet) {
    if (wallet == null) return '';
    QuoteInfoModel activeQuote = _getActiveQuote(wallet);
    return '${currencyString.value}${NumberFormatUtil.getNumberToCommaFromCurrency(activeQuote.price! * double.parse(NumberFormatUtil.getDecimalNumber(wallet.amount!, wallet.decimals!)), appCurrencySetting.value)}';
  }

  String getTransferableBalance(WalletInfoModel? wallet) {
    if (wallet == null) return '0';
    if (wallet.symbol == 'SOL') {
      double balanceAfterFee = double.parse(wallet.uiAmountString!) - 0.000005;
      if (balanceAfterFee < 0) return '0';
      return NumberFormatUtil.removeTrailingZero(balanceAfterFee.toStringAsFixed(wallet.decimals!));
    } else {
      return NumberFormatUtil.removeTrailingZero(wallet.uiAmountString!);
    }
  }
}
