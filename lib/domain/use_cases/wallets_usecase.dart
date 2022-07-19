import 'dart:async';
import 'package:dio/dio.dart';
import 'package:staika_app/data/models/send_transfer_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/account_info_entity.dart';
import 'package:staika_app/domain/entity/price_Info_entity.dart';
import 'package:staika_app/domain/entity/transaction_entity.dart';
import 'package:staika_app/domain/entity/wallet_fee_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/presentation/common/number_format.dart';

import 'verification_private_key_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/17
/// Time: 11:53 오전
class WalletsUseCase extends BaseUseCase {
  final WalletAccountInfoRepositoryImpl _account = WalletAccountInfoRepositoryImpl();
  final WalletPriceRepositoryImpl _priceRepo = WalletPriceRepositoryImpl();
  final WalletTransactionRepositoryImpl _transaction = WalletTransactionRepositoryImpl();
  final GetFeeInfoRepositoryImpl _fee = GetFeeInfoRepositoryImpl();
  final PostTransferRepositoryImpl transfer = PostTransferRepositoryImpl();

  Future<List<AccountInfoEntity>> _getInfo(CancelToken token) async {
    final LocalSaveUseCase saveUseCase = LocalSaveUseCase();
    final String? publicKey = await saveUseCase.loadPublicKey();
    return _account.getAccountInfo(token, publicKey!);
  }

  Future<List<PriceInfoEntity>> _getPriceInfo(CancelToken token, String mint) {
    return _priceRepo.getPriceInfo(token, mint);
  }

  Future<WalletModel> getWalletModels() {
    Completer<WalletModel> completer = Completer();

    helper.syncExecute2<List<AccountInfoEntity>, List<PriceInfoEntity>>(
        (cancelToken) => _getInfo(cancelToken), (cancelToken, item) {
      final StringBuffer sb = StringBuffer();
      for (var element in item) {
        if (element.tokenInfo.publicKey.isNotEmpty) {
          sb.write('${element.tokenInfo.publicKey},');
        }
      }
      return _getPriceInfo(cancelToken, sb.toString());
    }, (item, item2) {
      final List<WalletItemModel> tempList = [];
      final List<double> sumPriceList = [];
      item.asMap().forEach((index, value) {
        sumPriceList.add(item2[index].priceInfo.price * value.balance.amount);
        tempList.add(WalletItemModel(
            publicKey: value.publicKey,
            tokenInfo: value.tokenInfo,
            priceInfo: PriceInfoModel(
                price: item2[index].priceInfo.price,
                volume24h: item2[index].priceInfo.volume24h,
                currency: item2[index].priceInfo.currency,
                fullyDilutedMarketCap: item2[index].priceInfo.fullyDilutedMarketCap,
                lastUpdated: item2[index].priceInfo.lastUpdated,
                marketCap: item2[index].priceInfo.marketCap,
                marketCapDominance: item2[index].priceInfo.marketCapDominance,
                percentChange1h: item2[index].priceInfo.percentChange1h,
                percentChange7d: item2[index].priceInfo.percentChange7d,
                percentChange24h: item2[index].priceInfo.percentChange24h,
                volumeChange24h: item2[index].priceInfo.volumeChange24h,
                priceUI: NumberFormatUtil().getNumberToWon(item2[index].priceInfo.price, 4),
                percentChange1hUI: item2[index].priceInfo.percentChange1h.toStringAsFixed(2)),
            balance: value.balance,
            isUp: item2[index].priceInfo.percentChange1h >= 0,
            isNew: false,
            owner: value.owner));
      });

      final double result =
          sumPriceList.fold(0, (previousValue, element) => previousValue + element);
      final WalletModel walletModel = WalletModel(
          currentSumPrice: result,
          currentSumPriceUI: NumberFormatUtil().getNumberToWon(result, 4),
          itemList: tempList);
      completer.complete(walletModel);
    });

    return completer.future;
  }

  Future<List<TransactionEntity>> getTransactions(
      {required String wallet, required String account}) {
    final Completer<List<TransactionEntity>> completer = Completer();
    helper.execute<List<TransactionEntity>>(
        (cancelToken) => _transaction.getTransactions(cancelToken, wallet, account),
        (value) => completer.complete(value));
    return completer.future;
  }

  Future<WalletFeeEntity> getFee({required String wallet, required String account, required String destination, required String password}) async{
    final Completer<WalletFeeEntity> completer = Completer();
    final VerificationPrivateKeyUseCase verification = VerificationPrivateKeyUseCase();
    final LocalSaveUseCase local = LocalSaveUseCase();
    final publicKey = await local.loadPublicKey();
    final email = await local.loadEmail();


    final SendTransferModel model =
        SendTransferModel(amount: 0, destination: destination, secretKey: password);
    helper.execute<WalletFeeEntity>(
        (cancelToken) => _fee.getFee(cancelToken, wallet, account, model),
        (value) => completer.complete(value));
    return completer.future;
  }
}
