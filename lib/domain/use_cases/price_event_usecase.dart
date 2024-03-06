import 'dart:async';

import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart' as rx;
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/estimated_fee_info_model.dart';
import 'package:staika_app/data/models/price_model.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/token_info_model.dart';
import 'package:staika_app/data/models/wallet_info_model.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/22
/// Time: 2:12 오후
class PriceEventUseCase extends BaseUseCase {
  final GetEstimatedFeeInfoRepositoryImpl _fee = GetEstimatedFeeInfoRepositoryImpl();
  final Rx<WalletInfoModel> _walletItem = Rx(WalletInfoModel());
  final Rx<SendModel> _sendItem = Rx(SendModel());
  final Rx<PriceModel> _priceEvent = Rx(PriceModel(walletInfoModel: WalletInfoModel(), sendModel: SendModel()));
  final Rxn<EstimatedFeeInfoModel> _estimatedFeeModel = Rxn();
  final Rx<SecretKeyEvent> _secretKeyEvent = Rx(SecretKeyEvent(''));

  late OnEventSelectWalletItemModel _onEventSelectWallet;
  late OnEventSelectSendModel _onEventSelectSend;
  late OnEventSecretKey _onEventSecretKey;

  PriceEventUseCase() {
    _onEventSelectWallet = OnEventSelectWalletItemModel(_walletItem);
    _onEventSelectSend = OnEventSelectSendModel(_sendItem);
    _onEventSecretKey = OnEventSecretKey(_secretKeyEvent);
    rx.ZipStream.zip2<WalletInfoModel, SendModel, PriceModel>(_walletItem.stream, _sendItem.stream, (wallet, send) => PriceModel(walletInfoModel: wallet, sendModel: send)).listen(
      (value) {
        _priceEvent.value = value;
      },
    );

    ///시크릿 키 입력후 입력받는 이벤트

    addRxItems([_walletItem, _sendItem, _priceEvent, _estimatedFeeModel, _secretKeyEvent]);
  }

  void secretKeyEventListen(Function(String error) errorFunc) {
    // _walletsUseCase.setNetWorkDataHelper(getNetWorkHelper());

    addStreamSubscription('secretKeyEvent', _secretKeyEvent.listen((secretKeyEvent) async {
      _priceEvent.update((val) {
        val!.secretKey = secretKeyEvent.secretKey;
      });

      ///예상 수수료 조회 api
      try {
        await getEstimatedFee(symbol: _walletItem.value.symbol!, destination: _sendItem.value.publicKey);
      } catch (errorMessage) {
        errorFunc(errorMessage as String);
      }
    }));
  }

  Future<EstimatedFeeInfoModel> getEstimatedFee({required String symbol, required String destination}) async {
    final Completer<EstimatedFeeInfoModel> completer = Completer();
    final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();
    final String? wallet = await localSaveUseCase.loadPublicKey();
    if (wallet == null) {
      completer.completeError(Lang.current.no_wallet);
    }
    getNetWorkHelper().execute<EstimatedFeeInfoModel>((cancelToken) => _fee.getEstimatedFee(cancelToken, symbol, destination), (value) {
      _estimatedFeeModel.value = value;
      completer.complete(value);
    }, errorCallback: (error) {
      completer.completeError(error['errorMessage'] ?? error['message']);
    });
    return completer.future;
  }

  Rxn<EstimatedFeeInfoModel> getEstimatedFeeModel() {
    return _estimatedFeeModel;
  }

  Rx<PriceModel> getPriceModel() {
    return _priceEvent;
  }

  String validateTransfer(TokenInfoModel token) {
    return token.amount! - _estimatedFeeModel.value!.amount < 0 ? Lang.current.insufficient_fee : '';
  }

  @override
  void onClose() {
    _onEventSelectWallet.unregisterListener();
    _onEventSelectSend.unregisterListener();
    _onEventSecretKey.unregisterListener();
    super.onClose();
  }
}
