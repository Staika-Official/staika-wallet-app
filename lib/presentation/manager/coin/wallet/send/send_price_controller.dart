import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/price_calculator_usecase.dart';
import 'package:staika_app/domain/use_cases/price_event_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/16
/// Time: 11:16 오전
class SendPriceController extends BaseGetXController {
  final PriceCalculatorUseCase _useCase = PriceCalculatorUseCase();
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final PriceEventUseCase _priceEventUseCase = PriceEventUseCase();

  final RxString secretKey = RxString('');

  final RxString symbol = RxString('');
  final RxString priceUI = RxString('');
  final RxString amountUI = RxString('');
  final RxString increaseValue = RxString('');
  final Rx<Color> increaseColor = Rx(Colors.blueAccent);
  final RxString marketCapDateTimeUI = RxString('');
  final RxString logoUrl = RxString('');

  ///에러 메세지용
  final RxString priceMessage = RxString('');

  /// 최대 가진 코인수
  final RxDouble maxValue = 0.0.obs;

  ///현재 계산된 가격
  final RxString resultRx = RxString('0');

  ///bottom view
  final RxString bottomFeeValue = ''.obs;
  final RxString recipient = RxString('');
  final RxString recipientType = RxString('');
  final RxString fee = RxString('');
  final RxString notExistMessage = RxString('');
  final RxString shortageMessage = RxString('');
  final RxString totalWithdrawal = RxString('');
  final RxBool isNext = RxBool(true);
  final RxBool isAgreement = RxBool(false);
  final RxBool _isNotExist = RxBool(false);
  final RxBool isShortage = RxBool(false);

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_walletsUseCase)..add(_priceEventUseCase);
  }

  @override
  void onInit() {
    super.onInit();
    _priceEventUseCase.secretKeyEventListen(secretKey);
    _priceEventUseCase.priceEvent.listen((value) {
      symbol.value = value.itemModel.tokenInfo.symbol;
      priceUI.value = value.itemModel.priceInfo.priceUI;
      increaseValue.value =
      '${value.itemModel.isUp ? '+' : ''}${value.itemModel.priceInfo.percentChange1hUI}%${value
          .itemModel.isUp ? '▲' : '▼'}';
      increaseColor.value =
      value.itemModel.isUp ? const Color.fromARGB(255, 232, 0, 0) : Colors.blueAccent;
      marketCapDateTimeUI.value =
      '${value.itemModel.priceInfo.marketCapDateTimeUI} (CoinMarketCap)';
      logoUrl.value = value.itemModel.tokenInfo.logoUrl;
      amountUI.value = value.itemModel.balance.uiAmountString;
      recipient.value = value.sendModel.favoritesName.isEmpty
          ?value.sendModel.publicKey
          :value.sendModel.favoritesName;
      recipientType.value = value.sendModel.favoritesName.isEmpty ? '주소 :  ' : '받는 사람 :  ';
    });

    _priceEventUseCase.feeEntity.listen((value) {
      fee.value =
      '${value.fee.uiAmountString} ${_priceEventUseCase.isSol() ? TokenType.sol.tokenName : symbol
          .value}';
      totalWithdrawal.value =
      '${symbol.value == TokenType.sol.tokenName ? double.parse(resultRx.value) +
          double.parse(value.fee.uiAmountString) : double.parse(resultRx.value)} ${symbol.value}';
      _isNotExist.value = value.destination.status == FeeState.notExist.stateName;
      notExistMessage.value = _isNotExist.value
          ? '받는 분께서 토큰 계정을 가지고 있지 않아 계정 생성 비용이 발생하며, 이를 이해하고 진행을 원합니다.'
          : '';
      isShortage.value = _priceEventUseCase.isShortage();
      shortageMessage.value = isShortage.value ? _priceEventUseCase.getAmount() : "";
      agreementCheck(false);
    });
  }

  void agreementCheck(bool agreement) {
    isAgreement.value = agreement;
    if (_isNotExist.value) {
      isNext.value = agreement;
    }
  }


void percentCalculator(String percent) {
  resultRx.value =
      _useCase.percentageCalculator(maxPrice: maxValue.toString(), percent: percent).toString();
}

void dotCalculator() {
  resultRx.value = _useCase.dotCalculator(currentValue: resultRx.value);
}

void lastStringRemove() {
  resultRx.value = _useCase.lastStringRemove(currentValue: resultRx.value);
}

void addStringNumber(String input) {
  resultRx.value = _useCase.addStringNumber(
      maxValue: maxValue.toString(), currentValue: resultRx.value, inputValue: input);
}

void initResultString() {
  resultRx.value = '0';
}

void inputPassword() {
  Get.toNamed(Routes.coinPassword);
}

void next() {
  final PriceEvent event = PriceEvent(
      itemModel: _priceEventUseCase.priceEvent.value.itemModel,
      sendModel: _priceEventUseCase.priceEvent.value.sendModel,
      secretKey: secretKey.value,
      amount: double.parse(resultRx.value));

  RxEventBus.getInstance().postOneEvent(event);
  Get.toNamed(Routes.coinCompletion);
}}
