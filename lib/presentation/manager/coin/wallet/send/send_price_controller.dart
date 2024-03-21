import 'dart:math';

import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/data/models/price_model.dart';
import 'package:staika_app/data/models/token_info_model.dart';
import 'package:staika_app/data/models/wallet_info_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/price_calculator_usecase.dart';
import 'package:staika_app/domain/use_cases/price_event_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/common/number_format.dart';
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
  final RxString calculatedUIAmount = RxString('0');

  ///bottom view
  final RxString bottomFeeValue = ''.obs;
  final RxString recipient = RxString('');
  final RxString fee = RxString('');
  final RxString shortageMessage = RxString('');
  final RxString totalWithdrawal = RxString('');
  final RxBool isNext = RxBool(true);
  final RxBool isFeeCheck = RxBool(false);
  final RxBool isShortage = RxBool(false);
  final RxList<WalletInfoModel> walletList = RxList.empty();

  final RxString resultMsg = RxString('');

  @override
  List<BaseUseCase> creationUseCase() {
    return [_walletsUseCase, _priceEventUseCase];
  }

  @override
  void onInit() {
    super.onInit();
    _priceEventUseCase.secretKeyEventListen((error) => sendErrorMessage(error));
    addStreamSubscription(
      'priceEvent',
      _priceEventUseCase.getPriceModel().listen(
        (value) {
          walletItem.value = WalletInfoModel.fromJson(value.walletInfoModel.toJson());
          recipient.value = getPriorityRecipientType(value.sendModel);
          if (calculatedUIAmount.value == '0') {
            balanceTransaction.value = NumberFormatUtil.getNumberToCommaFromDecimals(walletItem.value!.uiAmountString!, walletItem.value!.decimals!);
            ;
          }
        },
      ),
    );

    addStreamSubscription(
      'feeEntity',
      _priceEventUseCase.getEstimatedFeeModel().listen(
        (value) async {
          fee.value = '${value?.uiAmountString ?? '0'} SOL';
          totalWithdrawal.value =
              '${walletItem.value?.symbol! == 'SOL' ? double.parse(calculatedUIAmount.value) + double.parse(value?.uiAmountString ?? '0') : double.parse(calculatedUIAmount.value)} ${walletItem.value?.symbol!}';

          shortageMessage.value = _priceEventUseCase.validateTransfer(await getSolBalance());
          isShortage.value = shortageMessage.isNotEmpty;
          isTrigger.value = !isTrigger.value;
          // agreementCheck(false);
        },
      ),
    );

    addStreamSubscription(
      'calculatedUIAmount',
      calculatedUIAmount.listen(
        (value) {
          priceTransaction.value = _useCase.priceTransaction(currentValue: value, oneTokenPrice: getOneTokenPrice(walletItem.value), currency: appCurrencySetting.value);
          isFeeCheck.value = _isPriceZero(value);
          balanceTransaction.value = _useCase.balanceTransaction(
            transferableBalance: getTransferableBalance(walletItem.value),
            initAmount: _priceEventUseCase.getPriceModel().value.walletInfoModel.uiAmountString!,
            decimals: _priceEventUseCase.getPriceModel().value.walletInfoModel.decimals!,
            currentValue: value,
          );
        },
      ),
    );

    addStreamSubscription(
      'isShortage',
      isShortage.listen(
        (isShortage) {
          isNext.value = !isShortage;
        },
      ),
    );

    addStreamSubscription(
      'isNext',
      isNext.listen(
        (isNext) {
          resultMsg.value = isNext ? Lang.current.send_token_confirmation : Lang.current.cannot_send;
        },
      ),
    );
  }

  Future<TokenInfoModel> getSolBalance() async {
    if (walletItem.value?.symbol != 'SOL') return await _walletsUseCase.getTokenBySymbol('SOL');
    return TokenInfoModel.fromJson(walletItem.value!.toJson());
  }

  bool _isPriceZero(String value) {
    final String tempReplace = value.replaceAll('.', '');
    final int result = int.parse(tempReplace);
    return result != 0;
  }

  void percentCalculator(String percent) {
    calculatedUIAmount.value = _useCase.percentageCalculator(maxPrice: getTransferableBalance(walletItem.value), percent: percent).toString();
  }

  void dotCalculator() {
    calculatedUIAmount.value = _useCase.dotCalculator(currentValue: calculatedUIAmount.value);
  }

  void lastStringRemove() {
    calculatedUIAmount.value = _useCase.lastStringRemove(currentValue: calculatedUIAmount.value);
  }

  void addStringNumber(String input) {
    calculatedUIAmount.value =
        _useCase.addStringNumber(transferableBalance: getTransferableBalance(walletItem.value), currentValue: calculatedUIAmount.value, inputValue: input, decimals: walletItem.value!.decimals!);
  }

  void initResultString() {
    calculatedUIAmount.value = '0';
  }

  void inputPassword() {
    _priceEventUseCase.getPriceModel().update((val) {
      val!.amount = double.parse(calculatedUIAmount.value);
    });
    Get.toNamed(Routes.coinPassword);
  }

  void next() {
    final PriceModel priceModel = _priceEventUseCase.getPriceModel().value;
    print('_priceEventUseCase.getEstimatedFeeModel().value! : ${_priceEventUseCase.getEstimatedFeeModel().value!}');
    final PriceEvent event = PriceEvent(
      walletItem: priceModel.walletInfoModel,
      sendModel: priceModel.sendModel,
      secretKey: priceModel.secretKey,
      feeEntity: _priceEventUseCase.getEstimatedFeeModel().value!,
      amount: double.parse(
        calculatedUIAmount.value,
      ),
      sendAmount: (double.parse(calculatedUIAmount.value) * pow(10, priceModel.walletInfoModel.decimals!)).toInt(),
      sendUiAmountString: calculatedUIAmount.value,
    );

    RxEventBus.getInstance().postOneEvent(event);
    Get.toNamed(Routes.coinCompletion);
  }
}
