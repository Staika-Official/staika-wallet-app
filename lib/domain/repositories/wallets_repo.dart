import 'package:dio/dio.dart';
import 'package:staika_app/data/models/price_info_model.dart';
import 'package:staika_app/data/models/send_favorite_model.dart';
import 'package:staika_app/data/models/send_transfer_model.dart';
import 'package:staika_app/data/models/token_info_model.dart';
import 'package:staika_app/data/models/transaction_info_model.dart';
import 'package:staika_app/data/models/transfer_request_body_model.dart';
import 'package:staika_app/data/models/wallet_secretkey_model.dart';
import 'package:staika_app/domain/entity/account_info_entity.dart';
import 'package:staika_app/domain/entity/lock_wallet_info_entity.dart';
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

abstract class GetSearchMemberRepository {
  Future<List<WalletMemberEntity>> searchMember(CancelToken token, Map<String, dynamic> model);
}

abstract class CreateWalletRepository {
  Future<WalletEntity> createWallet(CancelToken token, String userId);
}

@Deprecated('v1 api do not use')
abstract class GetWalletSecretKeyRepository {
  Future<WalletEntity> getWalletSecretKey(CancelToken token);
}

@Deprecated('v1 api do not use')
abstract class PostWalletSecretKeyRepository {
  Future<void> postWalletSecretKey(CancelToken token, WalletSecretKeyModel model);
}

@Deprecated('v1 api do not use')
abstract class GetAccountInfoRepository {
  Future<List<AccountInfoEntity>> getAccountInfo(CancelToken token, String wallet);
}

abstract class GetTokenRepository {
  Future<List<TokenInfoModel>> getTokenList(CancelToken token, String userId);
  Future<TokenInfoModel> getTokenBalance(CancelToken token, String symbol, String userId);
}

@Deprecated('v1 api do not use')
abstract class GetPriceInfoRepository {
  Future<List<PriceInfoEntity>> getPriceInfo(CancelToken token, String mint);
}

abstract class GetTokenPriceInfoRepository {
  Future<List<PriceInfoModel>> getPriceInfoList(CancelToken token);
  Future<PriceInfoModel> getPriceInfoBySymbol(CancelToken token, String symbol);
}

@Deprecated('v1 api do not use')
abstract class GetTransactionRepository {
  Future<List<TransactionEntity>> getTransactions(CancelToken token, String wallet, String account, Map<String, dynamic> queries);
}

abstract class GetTransactionHistoryRepository {
  Future<List<TransactionInfoModel>> getTransactionHistory(CancelToken token, String symbol, String userId);
}

@Deprecated('v1 api do not use')
abstract class GetFeeInfoRepository {
  Future<WalletFeeEntity> getFee(CancelToken token, String wallet, String account, SendTransferModel model);
}

abstract class GetEstimatedFeeInfoRepository {
  Future<List<PriceInfoModel>> getEstimatedFee(CancelToken token, String symbol, String destination);
}

@Deprecated('v1 api do not use')
abstract class PostTransferRepository {
  Future<WalletTransferEntity> postTransfer(CancelToken token, String wallet, String account, SendTransferModel model);
}

abstract class RequestTransferRepository {
  Future<void> requestTransfer(CancelToken token, String symbol, String userId, TransferRequestBodyModel transferModel);
}

abstract class GetRecentRepository {
  Future<List<WalletMemberEntity>> getRecentList(CancelToken token);
}

abstract class FavoriteRepository {
  Future<List<WalletMemberEntity>> getFavoriteList(CancelToken token, String userId);
  Future<WalletMemberEntity> postFavorite(CancelToken token, String userId, SendFavoriteModel favorite);
  Future<void> deleteFavorite(CancelToken token, String userId, int id);
  Future<WalletMemberEntity> patchFavorite(CancelToken cancelToken, String userId, int id, SendFavoriteModel favorite);
}

abstract class LockWalletInfoRepository {
  Future<List<LockWalletInfoEntity>> getLockWalletInfo(CancelToken token, String walletAddress);
}
