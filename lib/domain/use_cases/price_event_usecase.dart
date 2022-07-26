import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:rxdart/rxdart.dart' as RxDart;
import 'package:staika_app/domain/entity/wallet_fee_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/22
/// Time: 2:12 오후
class PriceEventUseCase extends BaseUseCase{
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final Rx<WalletItemModel> _walletItem = Rx(WalletItemModel(priceInfo: <PriceInfoModel>[]));
  final Rx<SendModel> _sendItem = Rx(SendModel());
  final Rx<PriceEvent> priceEvent = Rx(PriceEvent(
      itemModel: WalletItemModel(priceInfo: <PriceInfoModel>[]),
      sendModel: SendModel()));
  final Rx<WalletFeeEntity> feeEntity = Rx(const WalletFeeEntity());
  final RxString _secretKeyEvent = RxString('');
   double maxCoin =0.0;

  PriceEventUseCase(){

    OnEventSelectWalletItemModel(_walletItem);
    OnEventSelectSendModel(_sendItem);
    RxDart.ZipStream.zip2<WalletItemModel, SendModel, PriceEvent>(
        _walletItem.stream,
        _sendItem.stream,
            (wallet, send) => PriceEvent(itemModel: wallet, sendModel: send)).listen((value) {

      priceEvent.value = value;
      maxCoin = double.parse(value.itemModel.balance.uiAmountString);
    });
    ///시크릿 키 입력후 입력받는 이벤트
    OnEventSecretKey(_secretKeyEvent);
  }


  void secretKeyEventListen(RxString secretKeyRx){
    _walletsUseCase.setNetWorkDataHelper(helper);

    _secretKeyEvent.listen((secretKey) async {
      priceEvent.update((val) {
        val!.secretKey = secretKey;
      });
      ///예상 수수료 조회 api
      feeEntity.value = await _walletsUseCase.getFee(
          account: priceEvent.value.itemModel.publicKey,
          destination: priceEvent.value.sendModel.publicKey,
          password: priceEvent.value.secretKey,
          func: (error) => {errorMessage(error)});

      ///View -> bottom 호출 트리커
      secretKeyRx.value = secretKey;
    });

  }


  String getAmount() {
    if(isSol()){
      if (isShortage()) {
        return '수수료로 지급할 SOL 잔액이 부족합니다.';
      }
    }
    if (isShortage()) {
    return  '수수료가 부족합니다.';
    }
    return '';
  }
  bool isSol(){
    final String symbol = priceEvent.value.itemModel.tokenInfo.symbol;
    return symbol == TokenType.sol.tokenName || symbol == TokenType.ezt.tokenName;
  }

  bool isShortage() {
    final String amountString = priceEvent.value.itemModel.solBalance.uiAmountString;
   return double.parse(amountString) < 0.00005;
  }

}