import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';
import 'package:staika_app/domain/entity/account_info_entity.dart';
import 'package:staika_app/domain/entity/price_Info_entity.dart';
import 'package:staika_app/domain/entity/transaction_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/17
/// Time: 11:53 오전
class WalletsUseCase extends BaseUseCase{
  final WalletAccountInfoRepositoryImpl _infoRepo = WalletAccountInfoRepositoryImpl();
  final WalletPriceRepositoryImpl _priceRepo = WalletPriceRepositoryImpl();
  final WalletTransactionRepositoryImpl _transaction = WalletTransactionRepositoryImpl();

  List<PriceInfoEntity>? _priceList;

  List<AccountInfoEntity> getInfo() {
    return _infoRepo.getAccountInfo();
  }

  List<PriceInfoEntity> getPriceInfo() {
    return _priceList ??= _priceRepo.getPriceInfo();
  }

  List<WalletModel> getWalletModels() {
    var pr = getPriceInfo();
    var info = getInfo();
    return info
        .map<WalletModel>((e) => WalletModel(
            priceInfo: pr
                .where((element) => element.tokenInfo.symbol == e.tokenInfo.symbol)
                .first
                .priceInfo,
            tokenInfo: e.tokenInfo,
            balance: e.balance,
            owner: e.owner,
            publicKey: e.publicKey))
        .toList();
  }

  List<TransactionEntity> getTransactions() {
    return _transaction.getTransactions();
  }

}
