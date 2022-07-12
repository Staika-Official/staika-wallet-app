import 'dart:async';

import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/account_info_entity.dart';
import 'package:staika_app/domain/entity/price_Info_entity.dart';
import 'package:staika_app/domain/entity/transaction_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/17
/// Time: 11:53 오전
class WalletsUseCase extends BaseUseCase{
  final WalletAccountInfoRepositoryImpl _infoRepo = WalletAccountInfoRepositoryImpl();
  final WalletPriceRepositoryImpl _priceRepo = WalletPriceRepositoryImpl();
  final WalletTransactionRepositoryImpl _transaction = WalletTransactionRepositoryImpl();

  List<PriceInfoEntity>? _priceList;

  Future<List<AccountInfoEntity>> getInfo() async{
    final Completer<List<AccountInfoEntity>> completer = Completer();
     final LocalSaveUseCase  saveUseCase = LocalSaveUseCase();
    String? publicKey = await saveUseCase.loadPublicKey();
     helper.execute<List<AccountInfoEntity>>((cancelToken) => _infoRepo.getAccountInfo(publicKey!),
             (value) => completer.complete(value));

    return completer.future;
  }

  List<PriceInfoEntity> getPriceInfo() {
    return _priceList ??= _priceRepo.getPriceInfo();
  }

  List<WalletModel> getWalletModels() {
    var pr = getPriceInfo();
    var info = getInfo();
    return [];
    // return info
    //     .map<WalletModel>((e) => WalletModel(
    //         priceInfo: pr
    //             .where((element) => element.tokenInfo.symbol == e.tokenInfo.symbol)
    //             .first
    //             .priceInfo,
    //         tokenInfo: e.tokenInfo,
    //         balance: e.balance,
    //         owner: e.owner,
    //         publicKey: e.publicKey))
    //     .toList();
  }

  List<TransactionEntity> getTransactions() {
    return _transaction.getTransactions();
  }

}
