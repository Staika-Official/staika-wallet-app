import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/entity/wallet_fee_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/common/number_format.dart';
import 'package:staika_app/presentation/manager/coin/wallet/base_coin_controller.dart';

class SendCoinCompletionController extends BaseCoinGetXController implements OnEventListener<PriceEvent> {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  Rx<PriceEvent> priceEvent = Rx(PriceEvent(secretKey: '', sendModel: SendModel(), itemModel: WalletItemModel(priceInfo: <PriceInfoModel>[], solPriceInfo: <PriceInfoModel>[]), feeEntity: const WalletFeeEntity()));
  RxBool finishNetwork = RxBool(false);
  RxString resultMessage = RxString('전송중');
  RxString animationSrc = RxString('assets/images/coin_success.json');
  RxString address = RxString('');
  RxString sendFee = RxString('');
  RxString makeFee = RxString('');
  RxString remainBalance = RxString('');
  RxString remainBalanceCurrency = RxString('');
  RxString remainSolBalance = RxString('');
  RxString remainSolBalanceCurrency = RxString('');

  @override
  onInit() {
    super.onInit();
    RxEventBus.getInstance().oneEventRegisterListener(this);
  }

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_walletsUseCase);
  }

  sendTransfer({required String account, required String destination, required String secretKey, required double amount}) async{
    _walletsUseCase.postTransfer(account: account, destination: destination, password: secretKey, amount:  amount).then((value){
      finishNetwork.value = true;
      resultMessage.value = '보내기 신청 완료';
    }, onError: (error){
      finishNetwork.value = true;
      animationSrc.value = 'assets/images/coin_failed.json';
      resultMessage.value = '보내기 신청 실패';
    });
  }
  String _isSol(){
    final String symbol = priceEvent.value.itemModel.tokenInfo.symbol;
    return symbol == TokenType.sol.tokenName || symbol == TokenType.ezt.tokenName ?  TokenType.sol.tokenName  : symbol;
  }
  _setUIData(){
    String nickName = priceEvent.value.sendModel.nickname;
    address.value = nickName.isEmpty ?
      '주소 : ${priceEvent.value.sendModel.publicKey}' :
      '받는 사람 : $nickName';

    sendFee.value =  "${priceEvent.value.feeEntity.fee.uiAmountString} ${_isSol()}";
    var uiAmountString = priceEvent.value.feeEntity.destination.uiAmountString;
    makeFee.value = uiAmountString.isEmpty ? '' : '$uiAmountString ${_isSol()}';

    TokenType tokenType = TokenType.values.where((element) => element.tokenName == priceEvent.value.itemModel.tokenInfo.symbol).last;
    double remainBalD = 0.0;
    switch (tokenType) {
      case TokenType.sol:
        remainBalD = (double.parse(priceEvent.value.itemModel.balance.uiAmountString)
            - (priceEvent.value.amount + double.parse(priceEvent.value.feeEntity.feeSumUI)));
        remainBalance.value = '${remainBalD.toStringAsFixed(4)} ${tokenType.tokenName}';
        break;
      case TokenType.ezt:
        remainBalD = (double.parse(priceEvent.value.itemModel.balance.uiAmountString) - priceEvent.value.amount);
        remainBalance.value = '${remainBalD.toStringAsFixed(4)} ${tokenType.tokenName}';

        double remainSolBalanceD =
        (double.parse(priceEvent.value.itemModel.solBalance.uiAmountString)
        - double.parse(priceEvent.value.feeEntity.feeSumUI));
          final double tempPrice =  priceEvent.value.itemModel.solPriceInfo.isNotEmpty ? priceEvent.value.itemModel.solPriceInfo[currencyIndex.value].price : 0;

        remainSolBalanceCurrency.value = '≈ ${currencyString.value} '
            '${NumberFormatUtil.getNumberToWon(remainSolBalanceD * tempPrice, 4) }';

        remainSolBalance.value = '$remainSolBalanceD ${TokenType.sol.tokenName}';
        break;
    }
     final double tempPrice =  priceEvent.value.itemModel.priceInfo.isNotEmpty ? priceEvent.value.itemModel.priceInfo[currencyIndex.value].price : 0;

    remainBalanceCurrency.value = '≈ ${currencyString.value} '
        '${NumberFormatUtil.getNumberToWon(remainBalD * tempPrice, 4)}';
  }

  @override
  void onEvent(PriceEvent e) {
    setCurrencyString(e.itemModel.currencyType);
    setWalletItemModel(e.itemModel);
    priceEvent.value = e;

    _setUIData();

    sendTransfer(account: priceEvent.value.itemModel.publicKey,
        destination: priceEvent.value.sendModel.publicKey,
        secretKey: priceEvent.value.secretKey,
        amount: priceEvent.value.amount);
  }

}