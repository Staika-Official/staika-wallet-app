import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart' as RxDart;
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/entity/wallet_fee_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/price_calculator_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/16
/// Time: 11:16 오전
class SendPriceController extends BaseGetXController implements OnEventListener<String> {

  final PriceCalculatorUseCase _useCase = PriceCalculatorUseCase();
  final WalletsUseCase _walletsUseCase = WalletsUseCase();

  final Rx<WalletItemModel> walletItem = Rx(WalletItemModel(priceInfo: PriceInfoModel()));
  final Rx<SendModel> sendItem = Rx(SendModel());
  final RxString secretKey = RxString('');
  final Rx<WalletFeeEntity> fee = Rx(const WalletFeeEntity());
  final Rxn<PriceEvent> priceEvent = Rxn();

  ///에러 메세지용
  final Rx<String> priceMessage = RxString('');
  /// 최대 가진 코인수
  final RxDouble maxValue = 0.0.obs;
  ///현재 계산된 가격
  final RxString resultRx = RxString('0');

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_walletsUseCase);
  }

  @override
  void onInit() {
    super.onInit();
    OnEventSelectWalletItemModel(walletItem);
    OnEventSelectSendModel(sendItem);
    RxEventBus.getInstance().registerListener(this);
    // OnEventSecretKey(secretKey);
    //
    RxDart.ZipStream.zip2<WalletItemModel, SendModel, PriceEvent>(
        walletItem.stream,
        sendItem.stream,
        (wallet, send) =>
            PriceEvent(itemModel: wallet, sendModel: send)).listen((value) {
      priceEvent.value = value;
      maxValue.value = double.parse(value.itemModel.balance.uiAmountString);
      priceMessage.value = _isSolAmount(value.itemModel.tokenInfo.symbol,value.itemModel.solBalance.uiAmountString);

      // _getFeeInfo(
      //     account: value.itemModel.publicKey,
      //     destination: value.sendModel.publicKey,
      //     secretKey: value.secretKey);
    });
  }
  String _isSolAmount(String type,String amountString){
    if(double.parse(amountString) < 0.00005){
      final TokenType tokenType = TokenType.values.where((element) => element.tokenName == type).last;
      return tokenType == TokenType.ezt ? '수수료로 지급할 SOL 잔액이 부족합니다.' : '수수료가 부족합니다.';
    }
    return '';
  }

  void _getFeeInfo({required String account, required String destination, required String secretKey}) async {

    fee.value = await _walletsUseCase.getFee(
        account: account,
        destination: destination,
        password: secretKey,
        func: (error) => {sendErrorMessage(error)});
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

  void inputPassword(){
    Get.toNamed(Routes.coinPassword);
  }
  void next(){
    if (priceEvent.value != null) {
      final PriceEvent event = PriceEvent(itemModel: priceEvent.value!.itemModel,
          amount: double.parse(resultRx.value),
          sendModel: priceEvent.value!.sendModel,
          secretKey: priceEvent.value!.secretKey);
      RxEventBus.getInstance().postOneEvent(event);
      Get.toNamed(Routes.coinCompletion);
    }

  }

  @override
  void onEvent(String e) async{
    priceEvent.value?.secretKey = e;
    fee.value = await _walletsUseCase.getFee(
        account: priceEvent.value!.itemModel.publicKey,
        destination: priceEvent.value!.sendModel.publicKey,
        password: e,
        func: (error) => {sendErrorMessage(error)});
    secretKey.value = e;
  }

}
