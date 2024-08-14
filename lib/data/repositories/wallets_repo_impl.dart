import 'package:dio/dio.dart';
import 'package:staika_app/data/models/estimated_fee_info_model.dart';
import 'package:staika_app/data/models/nft_detail_model.dart';
import 'package:staika_app/data/models/nft_model.dart';
import 'package:staika_app/data/models/patch_favorite_model.dart';
import 'package:staika_app/data/models/price_info_model.dart';
import 'package:staika_app/data/models/send_favorite_model.dart';
import 'package:staika_app/data/models/test_wallet_create_model.dart';
import 'package:staika_app/data/models/test_wallet_info_model.dart';
import 'package:staika_app/data/models/token_info_model.dart';
import 'package:staika_app/data/models/transaction_info_model.dart';
import 'package:staika_app/data/models/wallet_key_pair_model.dart';
import 'package:staika_app/data/models/wallet_member_model.dart';
import 'package:staika_app/data/models/wallet_nft_transactions_list_model.dart';
import 'package:staika_app/data/models/wallet_nft_transfer_model.dart';
import 'package:staika_app/data/models/wallet_nft_transfer_response_model.dart';
import 'package:staika_app/data/models/wallet_solana_transfer_model.dart';
import 'package:staika_app/data/models/wallet_solana_transfer_response_model.dart';
import 'package:staika_app/data/repositories/base_repository_impl.dart';
import 'package:staika_app/domain/entity/lock_wallet_info_entity.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/07
/// Time: 3:54 오후

class SearchMemberRepositoryImpl extends BaseRepository implements SearchMemberRepository {
  @override
  BaseUrl baseUrl = BaseUrl.walletGo;

  @override
  Future<List<WalletMemberModel>> searchMemberByNickname(CancelToken token, String nickname) {
    return getAPIClient().searchMemberByNickname(token, 'solana', nickname, 0, 30);
  }
}

class WalletRepositoryImpl extends BaseRepository implements WalletRepository {
  @override
  BaseUrl baseUrl = BaseUrl.walletGo;

  @override
  Future<WalletEntity> createWallet(CancelToken token, String userId, WalletKeyPairModel keyPair) {
    return getAPIClient().createWallet(token, 'solana', userId, keyPair);
  }

  @override
  Future<WalletEntity> getWallet(CancelToken token, String userId) {
    return getAPIClient().getWallet(token, 'solana', userId);
  }

  @override
  Future<WalletEntity> getAddress(CancelToken token, String userId) {
    return getAPIClient().getAddress(token, 'solana', userId);
  }

  @override
  Future<void> disableWallet(CancelToken token, String userId) {
    return getAPIClient().disableWallet(token, 'solana', userId);
  }

  @override
  Future<void> verifyWallet(CancelToken token, String userId) {
    return getAPIClient().verifyWallet(token, 'solana', userId);
  }

  @override
  Future<void> createTestWallet(CancelToken token, TestWalletCreateModel testWalletCreateModel) {
    return getAPIClient().createTestWallet(token, testWalletCreateModel);
  }

  @override
  Future<List<TestWalletInfoModel>> getTestWallets(CancelToken token, String email) {
    return getAPIClient().getTestWallets(token, email);
  }

  @override
  Future<dynamic> getTestEmails(CancelToken token) {
    return getAPIClient().getTestEmails(token);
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

class WalletTransactionHistoryRepositoryImpl extends BaseRepository implements GetTransactionHistoryRepository {
  @override
  BaseUrl baseUrl = BaseUrl.walletGo;

  @override
  Future<List<TransactionInfoModel>> getTransactionHistory(CancelToken token, String symbol, String userId, int page, int size) {
    return getAPIClient().getTransactionHistory(token, 'solana', symbol, userId, 'WALLET', page, size);
  }
}

class RecentUserImpl extends BaseRepository implements GetRecentUserRepository {
  @override
  BaseUrl baseUrl = BaseUrl.walletGo;

  ///최근 조회 UI에 사용될 모델
  @override
  Future<List<WalletMemberModel>> getRecentUser(CancelToken token, String userId) {
    return getAPIClient().getRecentUser(token, 'solana', userId, 0, 30);
  }
}

class FavoriteListRepositoryImpl extends BaseRepository implements FavoriteRepository {
  @override
  BaseUrl baseUrl = BaseUrl.walletGo;

  @override
  Future<List<WalletMemberModel>> getFavoriteList(CancelToken token, String userId) {
    return getAPIClient().getFavorites(token, userId);
  }

  @override
  Future<void> deleteFavorite(CancelToken token, String userId, int id) {
    return getAPIClient().deleteFavorite(token, userId, id);
  }

  @override
  Future<WalletMemberModel> postFavorite(CancelToken token, String userId, SendFavoriteModel favorite) {
    return getAPIClient().postFavorite(token, userId, favorite);
  }

  @override
  Future<WalletMemberModel> patchFavorite(CancelToken token, String userId, int id, PatchFavoriteModel favorite) {
    return getAPIClient().patchFavorite(token, userId, id, favorite);
  }
}

class GetEstimatedFeeInfoRepositoryImpl extends BaseRepository implements GetEstimatedFeeInfoRepository {
  @override
  BaseUrl baseUrl = BaseUrl.walletGo;

  @override
  Future<EstimatedFeeInfoModel> getEstimatedFee(CancelToken token, String symbol, String destination) {
    return getAPIClient().getEstimatedFee(token, 'solana', symbol, destination);
  }
}

class RequestTransferRepositoryImpl extends BaseRepository implements RequestTransferRepository {
  @override
  BaseUrl baseUrl = BaseUrl.walletGo;

  @override
  Future<WalletSolanaTransferResponseModel> requestTransfer(CancelToken token, String symbol, String userId, WalletSolanaTransferModel transferModel) {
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

class SolanaClientAddressRepositoryImpl extends BaseRepository implements SolanaClientAddressRepository {
  @override
  BaseUrl baseUrl = BaseUrl.walletGo;

  @override
  Future<String> getProviderUrl(CancelToken token) {
    return getAPIClient().getProviderUrl(token);
  }
}

class NftRepositoryImpl extends BaseRepository implements NftRepository {
  @override
  BaseUrl baseUrl = BaseUrl.walletGo;

  @override
  Future<List<NftModel>> getNftList(CancelToken token, String userId) {
    return getAPIClient().getNftList(token, 'solana', userId);
  }

  @override
  Future<NftDetailModel> getNftDetail(CancelToken token, String mintAddress) {
    return getAPIClient().getNftDetail(token, 'solana', mintAddress);
  }

  @override
  Future<WalletNftTransferResponseModel> requestNftTransfer(CancelToken token, String userId, WalletNftTransferModel walletNftTransferModel) {
    return getAPIClient().requestNftTransfer(token, 'solana', userId, walletNftTransferModel);
  }

  @override
  Future<List<NftTransaction>> getNftTransactionsList(CancelToken token, String userId, int page, int size) {
    return getAPIClient().getNftTransactionsList(token, 'solana', userId, 'WALLET', page, size);
  }
}
