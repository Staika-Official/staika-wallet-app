import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/data/models/price_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/price_calculator_usecase.dart';
import 'package:staika_app/domain/use_cases/price_event_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/base_coin_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/16
/// Time: 11:16 오전
class SendPriceController extends BaseCoinGetXController {
  final PriceCalculatorUseCase _useCase = PriceCalculatorUseCase();
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final PriceEventUseCase _priceEventUseCase = PriceEventUseCase();

  final RxBool isTrigger = RxBool(false);
  final RxString priceTransaction = RxString('0');
  final RxString balanceTransaction = RxString('0');

  ///에러 메세지용
  final RxString priceMessage = RxString('');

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
  final RxString creationDestinationFee = RxString('');
  final RxBool isNext = RxBool(true);
  final RxBool isFeeCheck = RxBool(false);
  final RxBool isAgreement = RxBool(false);
  final RxBool isNotExist = RxBool(false);
  final RxBool isShortage = RxBool(false);

  final RxString resultMsg = RxString('');

  @override
  List<BaseUseCase> creationUseCase() {
    return [_walletsUseCase, _priceEventUseCase];
  }

  @override
  void onInit() {
    super.onInit();
    _priceEventUseCase.secretKeyEventListen(isTrigger, (error) => sendErrorMessage(error));
    addStreamSubscription(
        'priceEvent',
        _priceEventUseCase.getPriceModel().listen((value) {
          setCurrencyWalletItem(value.itemModel);
          recipient.value = getPriorityRecipientType(value.sendModel);
          recipientType.value = value.sendModel.favoritesName.isEmpty ? '${Lang.current.address} :  ' : '${Lang.current.recipient} :  ';
          if (resultRx.value == '0') {
            balanceTransaction.value = amountUI.value;
          }

          // _priceEventUseCase.setInitShortageType();
        }));

    addStreamSubscription(
        'feeEntity',
        _priceEventUseCase.getFeeEntity().listen((value) {
          fee.value = '${value.fee.uiAmountString} ${_priceEventUseCase.isSol() ? TokenType.sol.tokenName : symbol.value}';
          totalWithdrawal.value = '${symbol.value == TokenType.sol.tokenName ? double.parse(resultRx.value) + double.parse(value.fee.uiAmountString) : double.parse(resultRx.value)} ${symbol.value}';
          isNotExist.value = value.destination.status == FeeState.notExist.stateName;
          notExistMessage.value = isNotExist.value ? Lang.current.no_account_fee_desc : '';
          creationDestinationFee.value = '${value.destination.uiAmountString} ${_priceEventUseCase.isSol() ? TokenType.sol.tokenName : symbol.value}';

          shortageMessage.value = _priceEventUseCase.getAmount();
          isShortage.value = shortageMessage.isNotEmpty;
          // agreementCheck(false);
        }));

    addStreamSubscription('resultRx', resultRx.listen((value) {
      priceTransaction.value = _useCase.priceTransaction(currentValue: value, onePrice: price.value, currency: _priceEventUseCase.getPriceModel().value.itemModel.currency);
      isFeeCheck.value = _isPriceZero(value);
      balanceTransaction.value = _useCase.balanceTransaction(
          amountTakeFee: amountTakeFee.value, initAmount: amountUI.value, decimals: _priceEventUseCase.getPriceModel().value.itemModel.tokenInfo.decimals, currentValue: value);
    }));
    addStreamSubscription('isShortage', isShortage.listen((isShortage) {
      isNext.value = !isShortage;
    }));
    addStreamSubscription('isNext', isNext.listen((isNext) {
      resultMsg.value = isNext ? Lang.current.send_token_confirmation : Lang.current.cannot_send;
    }));
  }

  bool _isPriceZero(String value) {
    final String tempReplace = value.replaceAll('.', '');
    final int result = int.parse(tempReplace);
    return result != 0;
  }

  void agreementCheck(bool agreement) {
    isAgreement.value = agreement;
    // if (_isNotExist.value) {
    //   isNext.value = agreement;
    // }
  }

  void percentCalculator(String percent) {
    resultRx.value = _useCase.percentageCalculator(maxPrice: amountTakeFee.value, percent: percent).toString();
  }

  void dotCalculator() {
    resultRx.value = _useCase.dotCalculator(currentValue: resultRx.value);
  }

  void lastStringRemove() {
    resultRx.value = _useCase.lastStringRemove(currentValue: resultRx.value);
  }

  void addStringNumber(String input) {
    resultRx.value =
        _useCase.addStringNumber(maxValue: amountTakeFee.value, currentValue: resultRx.value, inputValue: input, decimals: _priceEventUseCase.getPriceModel().value.itemModel.tokenInfo.decimals);
  }

  void initResultString() {
    resultRx.value = '0';
  }

  void inputPassword() {
    _priceEventUseCase.getPriceModel().update((val) {
      val!.amount = double.parse(resultRx.value);
    });
    Get.toNamed(Routes.coinPassword);
  }

  void next() {
    final PriceModel priceModel = _priceEventUseCase.getPriceModel().value;
    final PriceEvent event = PriceEvent(
        itemModel: priceModel.itemModel, sendModel: priceModel.sendModel, secretKey: priceModel.secretKey, feeEntity: _priceEventUseCase.getFeeEntity().value, amount: double.parse(resultRx.value));

    RxEventBus.getInstance().postOneEvent(event);
    Get.toNamed(Routes.coinCompletion);
  }
}
