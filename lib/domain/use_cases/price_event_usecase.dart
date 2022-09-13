import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart' as RxDart;
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/price_model.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/entity/wallet_fee_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/22
/// Time: 2:12 오후
class PriceEventUseCase extends BaseUseCase {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final Rx<WalletItemModel> _walletItem = Rx(WalletItemModel(priceInfo: <PriceInfoModel>[], solPriceInfo: []));
  final Rx<SendModel> _sendItem = Rx(SendModel());
  final Rx<PriceModel> _priceEvent =
      Rx(PriceModel(itemModel: WalletItemModel(priceInfo: <PriceInfoModel>[], solPriceInfo: []), sendModel: SendModel()));
  final Rx<WalletFeeEntity> _feeEntity = Rx(const WalletFeeEntity());
  final Rx<SecretKeyEvent> _secretKeyEvent = Rx(SecretKeyEvent(''));

  late ShortageType _shortageType;
  late OnEventSecretKey _onEventSecretKey;

  PriceEventUseCase() {
    OnEventSelectWalletItemModel(_walletItem);
    OnEventSelectSendModel(_sendItem);
    RxDart.ZipStream.zip2<WalletItemModel, SendModel, PriceModel>(
        _walletItem.stream, _sendItem.stream, (wallet, send) => PriceModel(itemModel: wallet, sendModel: send)).listen((value) {
      _priceEvent.value = value;
    });

    ///시크릿 키 입력후 입력받는 이벤트
    _onEventSecretKey = OnEventSecretKey(_secretKeyEvent);

    setShortageType(SolShortage(feeEntity: _feeEntity.value, priceEvent: _priceEvent.value));
    addRxItems([_walletItem ,_sendItem, _priceEvent,_feeEntity,_secretKeyEvent]);
  }

  setShortageType(ShortageType shortageType) {
    _shortageType = shortageType;
  }

  void secretKeyEventListen(RxBool secretKeyRx, Function(String error) errorFunc) {
    _walletsUseCase.setNetWorkDataHelper(getNetWorkHelper());

    addStreamSubscription('secretKeyEvent', _secretKeyEvent.listen((secretKeyEvent) async {
      _priceEvent.update((val) {
        val!.secretKey = secretKeyEvent.secretKey;
      });

      ///예상 수수료 조회 api
      _walletsUseCase.getFee(
              account: _priceEvent.value.itemModel.publicKey,
              destination: _priceEvent.value.sendModel.publicKey,
              password: _priceEvent.value.secretKey)
          .then((value) {
        _feeEntity.value = value;
        ///View -> bottom 호출 트리거
        secretKeyRx.value = !secretKeyRx.value;
      }, onError: (error) {
        errorFunc(error);
      });


    }));
  }
  Rx<WalletFeeEntity> getFeeEntity(){
    return _feeEntity;
  }
  Rx<PriceModel> getPriceModel(){
    return _priceEvent;
  }
  bool isShortage() {
    return _shortageType.isShortage();
  }

  String getAmount() {
    setInitShortageType();

    return _shortageType.isShortage() ? '수수료 부족으로 진행할 수 없습니다.' : '';
  }

  void setInitShortageType() {
     final String symbol = _priceEvent.value.itemModel.tokenInfo.symbol;

    if (symbol == TokenType.sol.tokenName) {
      setShortageType(SolShortage(feeEntity: _feeEntity.value, priceEvent: _priceEvent.value));
    } else if (symbol == TokenType.ezt.tokenName || symbol == TokenType.stik.tokenName) {
      setShortageType(EZTShortage(feeEntity: _feeEntity.value, priceEvent: _priceEvent.value));
    }
  }

  bool isSol() {
    final String symbol = _priceEvent.value.itemModel.tokenInfo.symbol;
    return symbol == TokenType.sol.tokenName || symbol == TokenType.ezt.tokenName || symbol == TokenType.stik.tokenName;
  }

  @override
  void onClose() {
    _onEventSecretKey.unregisterListener();
    super.onClose();
  }
}

abstract class ShortageType {
  final WalletFeeEntity feeEntity;
  final PriceModel priceEvent;

  ShortageType({required this.feeEntity, required this.priceEvent});

  bool isShortage();
}

class SolShortage extends ShortageType {
  SolShortage({required super.feeEntity, required super.priceEvent});

  @override
  bool isShortage() {
    bool isNotExist = feeEntity.destination.status == FeeState.notExist.stateName;
    final String amountString = priceEvent.itemModel.solBalance.uiAmountString;
    double sum = 0;
    if (isNotExist) {
      sum = double.parse(feeEntity.fee.uiAmountString) + double.parse(feeEntity.destination.uiAmountString) + priceEvent.amount;
    } else {
      sum = double.parse(feeEntity.fee.uiAmountString) + priceEvent.amount;
    }
    return double.parse(amountString) < sum;
  }
}

class EZTShortage extends ShortageType {
  EZTShortage({required super.feeEntity, required super.priceEvent});

  @override
  bool isShortage() {
    bool isNotExist = feeEntity.destination.status == FeeState.notExist.stateName;
    final String amountString = priceEvent.itemModel.solBalance.uiAmountString;
    double sum = 0;
    if (isNotExist) {
      sum = double.parse(feeEntity.fee.uiAmountString) + double.parse(feeEntity.destination.uiAmountString);
    } else {
      sum = double.parse(feeEntity.fee.uiAmountString);
    }
    return double.parse(amountString) < sum;
  }
}
