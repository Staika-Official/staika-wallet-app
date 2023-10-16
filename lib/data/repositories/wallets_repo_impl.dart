import 'package:dio/dio.dart';
import 'package:staika_app/data/models/send_favorite_model.dart';
import 'package:staika_app/data/models/send_transfer_model.dart';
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

class GetWalletSecretKeyRepositoryImpl extends BaseRepository implements GetWalletSecretKeyRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  Future<WalletEntity> getWalletSecretKey(CancelToken token) {
    return getAPIClient().getSecretKey(token);
  }
}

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
  Future<WalletEntity> createWallet(CancelToken token) {
    return getAPIClient().postWallet(token);
  }
}

class WalletAccountInfoRepositoryImpl extends BaseRepository implements GetAccountInfoRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  Future<List<AccountInfoEntity>> getAccountInfo(CancelToken token, String wallet) {
    return getAPIClient().getWalletAccount(token, wallet);
  }
}

class WalletPriceRepositoryImpl extends BaseRepository implements GetPriceInfoRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  Future<List<PriceInfoEntity>> getPriceInfo(CancelToken token, String mint) {
    return getAPIClient().getPriceInfo(token, mint);
  }
}

class WalletTransactionRepositoryImpl extends BaseRepository implements GetTransactionRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  Future<List<TransactionEntity>> getTransactions(CancelToken token, String wallet, String account, Map<String, dynamic> queries) {
    return getAPIClient().getTransaction(token, wallet, account, queries);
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

class GetFeeInfoRepositoryImpl extends BaseRepository implements GetFeeInfoRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  Future<WalletFeeEntity> getFee(CancelToken token, String wallet, String account, SendTransferModel model) {
    return getAPIClient().postFee(token, wallet, account, model);
  }
}

class PostTransferRepositoryImpl extends BaseRepository implements PostTransferRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  Future<WalletTransferEntity> postTransfer(CancelToken token, String wallet, String account, SendTransferModel model) {
    return getAPIClient().postTransfer(token, wallet, account, model);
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
