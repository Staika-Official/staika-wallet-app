import 'package:dio/dio.dart';
import 'package:staika_app/data/models/send_favorite_model.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/send_transfer_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/data/models/wallet_secretkey_model.dart';
import 'package:staika_app/domain/entity/favorites_entity.dart';
import 'package:staika_app/domain/entity/account_info_entity.dart';
import 'package:staika_app/domain/entity/feeInfo_entity.dart';
import 'package:staika_app/domain/entity/price_Info_entity.dart';
import 'package:staika_app/domain/entity/transaction_entity.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';
import 'package:staika_app/domain/entity/wallet_fee_entity.dart';
import 'package:staika_app/domain/entity/wallet_member_search_entity.dart';
import 'package:staika_app/domain/entity/wallet_transfer_entity.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/07
/// Time: 3:53 오후

abstract class GetSearchMemberRepository{
  Future<List<WalletMemberEntity>> searchMember(CancelToken token,Map<String, dynamic> model);
}
abstract class CreateWalletRepository {
  Future<WalletEntity> createWallet(CancelToken token);
}

abstract class GetWalletSecretKeyRepository {
  Future<WalletEntity> getWalletSecretKey(CancelToken token);
}

abstract class PostWalletSecretKeyRepository {
  Future<void> postWalletSecretKey(CancelToken token,WalletSecretKeyModel model);
}

abstract class GetAccountInfoRepository {
  Future<List<AccountInfoEntity>> getAccountInfo(CancelToken token,String wallet);
}

abstract class GetPriceInfoRepository {
  Future<List<PriceInfoEntity>> getPriceInfo(CancelToken token,String mint);
}

abstract class GetTransactionRepository {
  Future<List<TransactionEntity>> getTransactions(CancelToken token,String wallet, String account ,Map<String, dynamic> queries);
}
abstract class GetFeeInfoRepository {
  Future<WalletFeeEntity> getFee(CancelToken token, String wallet, String account, SendTransferModel model);
}
abstract class PostTransferRepository {
  Future<WalletTransferEntity> postTransfer(CancelToken token, String wallet, String account, SendTransferModel model);
}
abstract class GetRecentRepository {
  Future<List<WalletMemberEntity>> getRecentList(CancelToken token);
}
abstract class FavoriteRepository{
  Future<List<WalletMemberEntity>> getFavoriteList(CancelToken token);
  Future<WalletMemberEntity> postFavorite(CancelToken token, SendFavoriteModel favorite);
  Future<void> deleteFavorite(CancelToken token, int id);
  Future<WalletMemberEntity> patchFavorite(CancelToken cancelToken, SendFavoriteModel favorite, int id);
}
