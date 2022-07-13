import 'dart:async';
import 'dart:developer';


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
class WalletsUseCase extends BaseUseCase {
  final WalletAccountInfoRepositoryImpl _infoRepo = WalletAccountInfoRepositoryImpl();
  final WalletPriceRepositoryImpl _priceRepo = WalletPriceRepositoryImpl();
  final WalletTransactionRepositoryImpl _transaction = WalletTransactionRepositoryImpl();

  Future<List<AccountInfoEntity>> _getInfo() async {
    final LocalSaveUseCase saveUseCase = LocalSaveUseCase();
    final String? publicKey = await saveUseCase.loadPublicKey();
    return _infoRepo.getAccountInfo(publicKey!);
  }

  Future<List<PriceInfoEntity>> _getPriceInfo(String mint) {
    return _priceRepo.getPriceInfo(mint);
  }

  Future<List<WalletModel>> getWalletModels() {
    Completer<List<WalletModel>> completer = Completer();

    helper.syncExecute2<List<AccountInfoEntity>,List<PriceInfoEntity>,List<WalletModel>>((cancelToken) => _getInfo(), (cancelToken, item) {
      StringBuffer sb = StringBuffer();
      for (var element in item) {
        if (element.tokenInfo.publicKey.isNotEmpty) {
          sb.write('${element.tokenInfo.publicKey},');
        }

      }
      return _getPriceInfo(sb.toString());
    } , (item ,item2) {
      log(item.toString());
      log(item2.toString());
    }
    );


   return completer.future;
    // CombineLatestStream.combine2<List<WalletModel>,List<PriceInfoEntity>>(streamOne, streamTwo, (a, b) => null)
    // _getInfo().asStream().flatMap((value) {
    //   final List<WalletModel> tempModel = [];
    //   for (var element in value) {
    //     sb.write(element.publicKey);
    //     sb.write(",");
    //     final WalletModel model = WalletModel(
    //       owner: element.owner,
    //       tokenInfo: element.tokenInfo,
    //       balance: element.balance,
    //       publicKey: element.publicKey,
    //       isNew: false,
    //       isUp: false,
    //     );
    //     tempModel.add(model);
    //   }
    //   return Stream.value(tempModel);
    // }).co.zipWith<List<PriceInfoEntity>, List<WalletModel>>(_getPriceInfo(sb.toString()).asStream(),
    // (t, s) {
    // for (var i = 0; i < t.length; ++i) {
    // t[i].priceInfo = s[i].priceInfo;
    // }
    // return t;
    // });
    // // helper.execute<List<WalletModel>>(
    // //     (cancelToken) => complete1.future, (p0) => complete2.complete(p0));
    //
    // return complete2.future;
    // // return info
    // //     .map<WalletModel>((e) => WalletModel(
    // //         priceInfo: pr
    // //             .where((element) => element.tokenInfo.symbol == e.tokenInfo.symbol)
    // //             .first
    // //             .priceInfo,
    // //         tokenInfo: e.tokenInfo,
    // //         balance: e.balance,
    // //         owner: e.owner,
    // //         publicKey: e.publicKey))
    // //     .toList();
  }

  List<TransactionEntity> getTransactions() {
    return _transaction.getTransactions();
  }
}
