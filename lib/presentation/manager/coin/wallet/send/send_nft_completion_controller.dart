import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solana/encoder.dart';
import 'package:solana/solana.dart' as solana;
import 'package:solana/src/rpc/dto/latest_blockhash.dart';
import 'package:solana_web3/solana_web3.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/solana_helper.dart';
import 'package:staika_app/data/models/nft_detail_model.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_info_model.dart';
import 'package:staika_app/data/models/wallet_nft_transfer_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/common/number_format.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
import 'package:staika_app/presentation/manager/coin/wallet/base_coin_controller.dart';

class SendNftCompletionController extends BaseCoinGetXController implements OnEventListener<SendNftEvent> {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final Rx<SendNftEvent> nftEvent = Rx(SendNftEvent(secretKey: '', sendModel: SendModel(), nftItem: NftDetailModel(), walletItem: WalletInfoModel()));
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
  RxBool isNftTransaction = RxBool(false);

  @override
  onInit() {
    super.onInit();
    RxEventBus.getInstance().oneEventRegisterListener(this);
  }

  @override
  onReady() {
    super.onReady();

    if (isNftTransaction.value) {}
  }

  @override
  void onEvent(SendNftEvent e) {
    nftEvent.value = e;
    _setUIData();

    transferNft(
      accountSecretKey: nftEvent.value.secretKey,
      toAddress: nftEvent.value.sendModel.publicKey,
      nftMintAddress: nftEvent.value.nftItem.address!,
      feeAmount: nftEvent.value.feeEntity!.amount,
    );
  }

  @override
  List<BaseUseCase> creationUseCase() {
    return [_walletsUseCase];
  }

  Future<void> transferNft({required String accountSecretKey, required String toAddress, required String nftMintAddress, required int feeAmount}) async {
    late final solana.SolanaClient solanaClient;
    late final solana.Ed25519HDKeyPair sender;
    late final solana.Ed25519HDPublicKey receiver;
    late final solana.Message message;
    late final LatestBlockhashResult recentBlockhash;
    late final SignedTx tx;

    try {
      String url = await _walletsUseCase.getProviderUrl();

      solanaClient = solana.SolanaClient(rpcUrl: Uri.parse(url), websocketUrl: Uri.parse(url.replaceAll('https', 'wss')));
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
      receiver = solana.Ed25519HDPublicKey.fromBase58(toAddress);

      final mint = solana.Ed25519HDPublicKey.fromBase58(nftMintAddress);
      message = await getNftTransferMessage(solanaClient, sender, receiver, mint, feeAmount);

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

    WalletNftTransferModel transferModel = WalletNftTransferModel(toPublicKey: toAddress, encodedTransaction: tx.encode(), feePay: false);

    _walletsUseCase.transferNft(transferModel).then((value) {
      finishNetwork.value = true;
      resultMessage.value = Lang.current.send_request_success;
      resultColor.value = Colors.black;
    }, onError: (error) {
      finishNetwork.value = true;
      animationSrc.value = 'assets/images/coin_failed.json';
      resultMessage.value = Lang.current.send_request_fail;
      resultColor.value = Colors.red;
      errorMessage.value = error;
    });
  }

  _setUIData() {
    address.value = getPriorityRecipientType(nftEvent.value.sendModel);

    sendFee.value = "${NumberFormatUtil.removeTrailingZero(nftEvent.value.feeEntity!.uiAmountString)} SOL";

    double remainBalD = 0.0;

    remainBalD = (double.parse(nftEvent.value.walletItem.uiAmountString!) - double.parse(nftEvent.value.feeEntity!.uiAmountString));
    remainBalance.value = '${NumberFormatUtil.removeTrailingZero(NumberFormatUtil.getNumberToCommaFromDecimals(remainBalD.toString(), 9))} ${nftEvent.value.walletItem.symbol}';

    final double tempPrice = nftEvent.value.walletItem.quotes!.isNotEmpty ? nftEvent.value.walletItem.quotes![currencyIndex.value].price! : 0;

    remainBalanceCurrency.value = '≈ ${currencyString.value} ${NumberFormatUtil.getNumberToCommaFromCurrency(remainBalD * tempPrice, appCurrencySetting.value)}';
  }

  completionButtonClick() {
    RxEventBus.getInstance().postEvent(SendCompletionEvent());
    Get.until((route) => Get.currentRoute == Routes.coinList);
  }
}
