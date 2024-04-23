import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solana/encoder.dart';
import 'package:solana/solana.dart' as solana;
import 'package:solana/src/rpc/dto/latest_blockhash.dart';
import 'package:solana_web3/solana_web3.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/solana_helper.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_info_model.dart';
import 'package:staika_app/data/models/wallet_solana_transfer_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/common/number_format.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/base_coin_controller.dart';

class SendCoinCompletionController extends BaseCoinGetXController implements OnEventListener<PriceEvent> {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  Rx<PriceEvent> priceEvent = Rx(PriceEvent(secretKey: '', sendModel: SendModel(), walletItem: WalletInfoModel()));
  RxBool finishNetwork = RxBool(false);
  RxString resultMessage = RxString(Lang.current.transaction_in_progress);
  Rx<Color> resultColor = Rx(Colors.black);
  RxString animationSrc = RxString('assets/images/coin_success.json');
  RxString address = RxString('');
  RxString sendFee = RxString('');
  RxString remainBalance = RxString('');
  RxString remainBalanceCurrency = RxString('');
  RxString sendCoin = RxString('');
  RxString errorMessage = RxString('');

  @override
  onInit() {
    super.onInit();
    RxEventBus.getInstance().oneEventRegisterListener(this);
  }

  @override
  void onEvent(PriceEvent e) {
    priceEvent.value = e;
    sendCoin.value = priceEvent.value.amount.toString();
    _setUIData();
    if (priceEvent.value.amount.toString().contains('e')) {
      sendCoin.value = priceEvent.value.amount.toStringAsFixed(int.parse(priceEvent.value.amount.toString().characters.last));
    }

    transferSolana(
      accountSecretKey: priceEvent.value.secretKey,
      toAddress: priceEvent.value.sendModel.publicKey,
      sendAmount: priceEvent.value.sendAmount,
      sendUiAmountString: priceEvent.value.sendUiAmountString,
      walletItem: priceEvent.value.walletItem,
      feeAmount: priceEvent.value.feeEntity!.amount,
    );
  }

  @override
  List<BaseUseCase> creationUseCase() {
    return [_walletsUseCase];
  }

  Future<void> transferSolana(
      {required String accountSecretKey, required String toAddress, required int sendAmount, required String sendUiAmountString, required WalletInfoModel walletItem, required int feeAmount}) async {
    late final solana.SolanaClient solanaClient;
    late final solana.Ed25519HDKeyPair sender;
    late final LatestBlockhashResult recentBlockhash;
    late final SignedTx tx;

    try {
      List<dynamic> urls = await _walletsUseCase.getProviderUrl();
      dynamic address = urls.singleWhere((element) {
        return element['key'] == 'helius';
      });

      solanaClient = solana.SolanaClient(rpcUrl: Uri.parse(address['value']), websocketUrl: Uri.parse(address['value']));
    } catch (e) {
      finishNetwork.value = true;
      animationSrc.value = 'assets/images/coin_failed.json';
      resultMessage.value = Lang.current.send_request_fail;
      resultColor.value = Colors.red;
      errorMessage.value = e.toString();
      return;
    }

    try {
      sender = await solana.Ed25519HDKeyPair.fromPrivateKeyBytes(
        privateKey: base58.decode(accountSecretKey).sublist(0, 32),
      );
      final receiver = solana.Ed25519HDPublicKey.fromBase58(toAddress);

      solana.Message message;
      if (walletItem.symbol == 'SOL') {
        message = getSolTransferMessage(sender.publicKey, receiver, sendAmount, feeAmount);
      } else {
        final mint = solana.Ed25519HDPublicKey.fromBase58(walletItem.tokenAddress!);
        message = await getSplTransferMessage(solanaClient, sender, receiver, mint, sendAmount, feeAmount);
      }

      print('sender: ${sender.address}');

      recentBlockhash = await solanaClient.rpcClient.getLatestBlockhash(commitment: solana.Commitment.confirmed);
      final CompiledMessage compiledMessage = message.compile(
        recentBlockhash: recentBlockhash.value.blockhash,
        feePayer: solana.Ed25519HDPublicKey.fromBase58(sender.address),
      );

      final List<solana.Signature> signatures = [];
      signatures.add(await sender.sign(compiledMessage.toByteArray()));

      tx = SignedTx(
        compiledMessage: compiledMessage,
        signatures: signatures,
      );
    } catch (e) {
      finishNetwork.value = true;
      animationSrc.value = 'assets/images/coin_failed.json';
      resultMessage.value = Lang.current.send_request_fail;
      resultColor.value = Colors.red;
      errorMessage.value = 'Solana Network Error';
      return;
    }

    // API Call
    _walletsUseCase.transferSolana(symbol: walletItem.symbol!, transferModel: WalletSolanaTransferModel(uiAmount: sendUiAmountString, toPublicKey: toAddress, encodedTransaction: tx.encode())).then(
      (value) {
        finishNetwork.value = true;
        resultMessage.value = Lang.current.send_request_success;
        resultColor.value = Colors.black;
      },
      onError: (error) {
        finishNetwork.value = true;
        animationSrc.value = 'assets/images/coin_failed.json';
        resultMessage.value = Lang.current.send_request_fail;
        resultColor.value = Colors.red;
        errorMessage.value = error;
      },
    );
  }

  _setUIData() {
    address.value = getPriorityRecipientType(priceEvent.value.sendModel);

    sendFee.value = "${NumberFormatUtil.removeTrailingZero(priceEvent.value.feeEntity!.uiAmountString)} SOL";

    TokenType tokenType = TokenType.values.singleWhere((element) => element.tokenName == priceEvent.value.walletItem.symbol!);
    double remainBalD = 0.0;

    switch (tokenType) {
      case TokenType.sol:
        remainBalD = (double.parse(priceEvent.value.walletItem.uiAmountString!) - (priceEvent.value.amount + double.parse(priceEvent.value.feeEntity!.uiAmountString)));
        remainBalance.value = '${NumberFormatUtil.removeTrailingZero(NumberFormatUtil.getNumberToCommaFromDecimals(remainBalD.toString(), 9))} ${priceEvent.value.walletItem.symbol}';
        break;
      case TokenType.stik:
        remainBalD = (double.parse(priceEvent.value.walletItem.uiAmountString!) - priceEvent.value.amount);
        remainBalance.value = '${NumberFormatUtil.removeTrailingZero(NumberFormatUtil.getNumberToCommaFromDecimals(remainBalD.toString(), 9))} ${tokenType.tokenName}';
        break;
    }
    final double tempPrice = priceEvent.value.walletItem.quotes!.isNotEmpty ? priceEvent.value.walletItem.quotes![currencyIndex.value].price! : 0;

    remainBalanceCurrency.value = '≈ ${currencyString.value} ${NumberFormatUtil.getNumberToCommaFromCurrency(remainBalD * tempPrice, appCurrencySetting.value)}';
  }

  completionButtonClick() {
    final SendCoinCompletionEvent event = SendCoinCompletionEvent();
    RxEventBus.getInstance().postEvent(event);
    Get.until((route) => Get.currentRoute == Routes.coinList);
  }
}
