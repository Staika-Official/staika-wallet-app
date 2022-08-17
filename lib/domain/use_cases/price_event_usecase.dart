import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/price_model.dart';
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
class PriceEventUseCase extends BaseUseCase {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final Rx<WalletItemModel> _walletItem = Rx(WalletItemModel(priceInfo: <PriceInfoModel>[], solPriceInfo: []));
  final Rx<SendModel> _sendItem = Rx(SendModel());
  final Rx<PriceModel> priceEvent =
      Rx(PriceModel(itemModel: WalletItemModel(priceInfo: <PriceInfoModel>[], solPriceInfo: []), sendModel: SendModel()));
  final Rx<WalletFeeEntity> feeEntity = Rx(const WalletFeeEntity());
  final Rx<SecretKeyEvent> _secretKeyEvent = Rx(SecretKeyEvent(''));
  double maxCoin = 0.0;
  late ShortageType _shortageType;
  late OnEventSecretKey onEventSecretKey;

  PriceEventUseCase() {
    OnEventSelectWalletItemModel(_walletItem);
    OnEventSelectSendModel(_sendItem);
    RxDart.ZipStream.zip2<WalletItemModel, SendModel, PriceModel>(
        _walletItem.stream, _sendItem.stream, (wallet, send) => PriceModel(itemModel: wallet, sendModel: send)).listen((value) {
      priceEvent.value = value;
      maxCoin = double.parse(value.itemModel.balance.uiAmountString);
    });

    ///시크릿 키 입력후 입력받는 이벤트
    onEventSecretKey = OnEventSecretKey(_secretKeyEvent);

    setShortageType(SolShortage(feeEntity: feeEntity.value, priceEvent: priceEvent.value));
  }

  setShortageType(ShortageType shortageType) {
    _shortageType = shortageType;
  }

  void secretKeyEventListen(RxBool secretKeyRx) {
    _walletsUseCase.setNetWorkDataHelper(helper);

    _secretKeyEvent.listen((secretKeyEvent) async {
      priceEvent.update((val) {
        val!.secretKey = secretKeyEvent.secretKey;
      });

      ///예상 수수료 조회 api
      feeEntity.value = await _walletsUseCase.getFee(
          account: priceEvent.value.itemModel.publicKey,
          destination: priceEvent.value.sendModel.publicKey,
          password: priceEvent.value.secretKey,
          func: (error) => {errorMessage(error)});
      // feeSubject.add(feeEntity.value);
      ///View -> bottom 호출 트리거
      secretKeyRx.value = !secretKeyRx.value;
    });
  }

  bool isShortage() {
    return _shortageType.isShortage();
  }

  String getAmount() {
    final String symbol = priceEvent.value.itemModel.tokenInfo.symbol;

    if (symbol == TokenType.sol.tokenName) {
      setShortageType(SolShortage(feeEntity: feeEntity.value, priceEvent: priceEvent.value));
    } else if (symbol == TokenType.ezt.tokenName || symbol == TokenType.stik.tokenName) {
      setShortageType(EZTShortage(feeEntity: feeEntity.value, priceEvent: priceEvent.value));
    }

    return _shortageType.isShortage() ? '수수료 부족으로 진행할 수 없습니다.' : '';

    if (_shortageType.isShortage()) {
      return isSol() ? '수수료 부족으로 진행할 수 없습니다.' : '수수료가 부족합니다.';
    }
    return '';
  }

  bool isSol() {
    final String symbol = priceEvent.value.itemModel.tokenInfo.symbol;
    return symbol == TokenType.sol.tokenName || symbol == TokenType.ezt.tokenName || symbol == TokenType.stik.tokenName;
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
