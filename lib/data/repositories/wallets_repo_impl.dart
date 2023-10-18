import 'package:dio/dio.dart';
import 'package:staika_app/data/models/price_info_model.dart';
import 'package:staika_app/data/models/send_favorite_model.dart';
import 'package:staika_app/data/models/send_transfer_model.dart';
import 'package:staika_app/data/models/token_info_model.dart';
import 'package:staika_app/data/models/transaction_info_model.dart';
import 'package:staika_app/data/models/transfer_request_body_model.dart';
import 'package:staika_app/data/models/wallet_secretkey_model.dart';
import 'package:staika_app/data/repositories/base_repository_impl.dart';
import 'package:staika_app/domain/entity/account_info_entity.dart';
import 'package:staika_app/domain/entity/lock_wallet_info_entity.dart';
import 'package:staika_app/domain/entity/price_Info_entity.dart';
import 'package:staika_app/domain/entity/transaction_entity.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';
import 'package:staika_app/domain/entity/wallet_fee_entity.dart';
import 'package:staika_app/domain/entity/wallet_member_search_entity.dart';
import 'package:staika_app/domain/entity/wallet_transfer_entity.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/07
/// Time: 3:54 오후

class GetSearchMemberRepositoryImpl extends BaseRepository implements GetSearchMemberRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  Future<List<WalletMemberEntity>> searchMember(CancelToken token, Map<String, dynamic> model) {
    return getAPIClient().searchMember(token, model);
  }
}

@Deprecated('v1 api do not use')
class GetWalletSecretKeyRepositoryImpl extends BaseRepository implements GetWalletSecretKeyRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  Future<WalletEntity> getWalletSecretKey(CancelToken token) {
    return getAPIClient().getSecretKey(token);
  }
}

@Deprecated('v1 api do not use')
class PostWalletSecretKeyRepositoryImpl extends BaseRepository implements PostWalletSecretKeyRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  Future<void> postWalletSecretKey(CancelToken token, WalletSecretKeyModel model) {
    return getAPIClient().postSecretKey(token, model);
  }
}

class CreateWalletRepositoryImpl extends BaseRepository implements CreateWalletRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  Future<WalletEntity> createWallet(CancelToken token, String userId) {
    return getAPIClient().createWallet(token, 'solana', userId);
  }
}

@Deprecated('v1 api do not use')
class WalletAccountInfoRepositoryImpl extends BaseRepository implements GetAccountInfoRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  Future<List<AccountInfoEntity>> getAccountInfo(CancelToken token, String wallet) {
    return getAPIClient().getWalletAccount(token, wallet);
  }
}

class TokenInfoRepositoryImpl extends BaseRepository implements GetTokenRepository {
  @override
  BaseUrl baseUrl = BaseUrl.walletGo;

  @override
  Future<List<TokenInfoModel>> getTokenList(CancelToken token, String userId) {
    return getAPIClient().getTokenList(token, 'solana', userId);
  }

  @override
  Future<TokenInfoModel> getTokenBalance(CancelToken token, String symbol, String userId) {
    return getAPIClient().getTokenBalance(token, 'solana', symbol, userId);
  }
}

@Deprecated('v1 api do not use')
class WalletPriceRepositoryImpl extends BaseRepository implements GetPriceInfoRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  Future<List<PriceInfoEntity>> getPriceInfo(CancelToken token, String mint) {
    return getAPIClient().getPriceInfo(token, mint);
  }
}

class TokenPriceRepositoryImpl extends BaseRepository implements GetTokenPriceInfoRepository {
  @override
  BaseUrl baseUrl = BaseUrl.walletGo;

  @override
  Future<List<PriceInfoModel>> getPriceInfoList(CancelToken token) {
    return getAPIClient().getPriceInfoList(token, 'cmc', 'solana');
  }

  @override
  Future<PriceInfoModel> getPriceInfoBySymbol(CancelToken token, String symbol) {
    return getAPIClient().getPriceInfoBySymbol(token, 'cmc', 'solana', symbol);
  }
}

@Deprecated('v1 api do not use')
class WalletTransactionRepositoryImpl extends BaseRepository implements GetTransactionRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  Future<List<TransactionEntity>> getTransactions(CancelToken token, String wallet, String account, Map<String, dynamic> queries) {
    return getAPIClient().getTransaction(token, wallet, account, queries);
  }
}

class WalletTransactionHistoryRepositoryImpl extends BaseRepository implements GetTransactionHistoryRepository {
  @override
  BaseUrl baseUrl = BaseUrl.walletGo;

  @override
  Future<List<TransactionInfoModel>> getTransactionHistory(CancelToken token, String symbol, String userId) {
    return getAPIClient().getTransactionHistory(token, 'solana', symbol, userId);
  }
}

class RecentListImpl extends BaseRepository implements GetRecentRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  ///최근 조회 UI에 사용될 모델
  @override
  Future<List<WalletMemberEntity>> getRecentList(CancelToken token) {
    return getAPIClient().getRecentMember(token);
  }
}

class FavoriteListRepositoryImpl extends BaseRepository implements FavoriteRepository {
  @override
  BaseUrl baseUrl = BaseUrl.walletGo;

  @override
  Future<List<WalletMemberEntity>> getFavoriteList(CancelToken token, String userId) {
    return getAPIClient().getFavorites(token, userId);
  }

  @override
  Future<void> deleteFavorite(CancelToken token, String userId, int id) {
    return getAPIClient().deleteFavorite(token, userId, id);
  }

  @override
  Future<WalletMemberEntity> postFavorite(CancelToken token, String userId, SendFavoriteModel favorite) {
    return getAPIClient().postFavorite(token, userId, favorite);
  }

  @override
  Future<WalletMemberEntity> patchFavorite(CancelToken token, String userId, int id, SendFavoriteModel favorite) {
    return getAPIClient().patchFavorite(token, userId, id, favorite);
  }
}

@Deprecated('v1 api do not use')
class GetFeeInfoRepositoryImpl extends BaseRepository implements GetFeeInfoRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  Future<WalletFeeEntity> getFee(CancelToken token, String wallet, String account, SendTransferModel model) {
    return getAPIClient().postFee(token, wallet, account, model);
  }
}

class GetEstimatedFeeInfoRepositoryImpl extends BaseRepository implements GetEstimatedFeeInfoRepository {
  @override
  BaseUrl baseUrl = BaseUrl.walletGo;

  @override
  Future<List<PriceInfoModel>> getEstimatedFee(CancelToken token, String symbol, String destination) {
    return getAPIClient().getEstimatedFee(token, 'solana', symbol, destination);
  }
}

@Deprecated('v1 api do not use')
class PostTransferRepositoryImpl extends BaseRepository implements PostTransferRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  Future<WalletTransferEntity> postTransfer(CancelToken token, String wallet, String account, SendTransferModel model) {
    return getAPIClient().postTransfer(token, wallet, account, model);
  }
}

class RequestTransferRepositoryImpl extends BaseRepository implements RequestTransferRepository {
  @override
  BaseUrl baseUrl = BaseUrl.walletGo;

  @override
  Future<void> requestTransfer(CancelToken token, String symbol, String userId, TransferRequestBodyModel transferModel) {
    return getAPIClient().requestTransfer(token, 'solana', symbol, userId, transferModel);
  }
}

class LockWalletInfoRepositoryImpl extends BaseRepository implements LockWalletInfoRepository {
  @override
  BaseUrl baseUrl = BaseUrl.walletGo;

  @override
  Future<List<LockWalletInfoEntity>> getLockWalletInfo(CancelToken token, String walletAddress) {
    return getAPIClient().getLockWalletInfo(token, walletAddress);
  }
}
