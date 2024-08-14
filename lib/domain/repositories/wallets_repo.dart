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
import 'package:staika_app/domain/entity/lock_wallet_info_entity.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/07
/// Time: 3:53 오후

abstract class SearchMemberRepository {
  Future<List<WalletMemberModel>> searchMemberByNickname(CancelToken token, String nickname);
}

abstract class WalletRepository {
  Future<WalletEntity> createWallet(CancelToken token, String userId, WalletKeyPairModel keyPair);
  Future<WalletEntity> getWallet(CancelToken token, String userId);
  Future<WalletEntity> getAddress(CancelToken token, String userId);
  Future<void> disableWallet(CancelToken token, String userId);
  Future<void> verifyWallet(CancelToken token, String userId);
  Future<void> createTestWallet(CancelToken token, TestWalletCreateModel testWalletCreateModel);
  Future<List<TestWalletInfoModel>> getTestWallets(CancelToken token, String email);
  Future<dynamic> getTestEmails(CancelToken token);
}

abstract class GetTokenRepository {
  Future<List<TokenInfoModel>> getTokenList(CancelToken token, String userId);
  Future<TokenInfoModel> getTokenBalance(CancelToken token, String symbol, String userId);
}

abstract class GetTokenPriceInfoRepository {
  Future<List<PriceInfoModel>> getPriceInfoList(CancelToken token);
  Future<PriceInfoModel> getPriceInfoBySymbol(CancelToken token, String symbol);
}

abstract class GetTransactionHistoryRepository {
  Future<List<TransactionInfoModel>> getTransactionHistory(CancelToken token, String symbol, String userId, int page, int size);
}

abstract class GetEstimatedFeeInfoRepository {
  Future<EstimatedFeeInfoModel> getEstimatedFee(CancelToken token, String symbol, String destination);
}

abstract class RequestTransferRepository {
  Future<WalletSolanaTransferResponseModel> requestTransfer(CancelToken token, String symbol, String userId, WalletSolanaTransferModel transferModel);
}

abstract class GetRecentUserRepository {
  Future<List<WalletMemberModel>> getRecentUser(CancelToken token, String userId);
}

abstract class FavoriteRepository {
  Future<List<WalletMemberModel>> getFavoriteList(CancelToken token, String userId);
  Future<WalletMemberModel> postFavorite(CancelToken token, String userId, SendFavoriteModel favorite);
  Future<void> deleteFavorite(CancelToken token, String userId, int id);
  Future<WalletMemberModel> patchFavorite(CancelToken cancelToken, String userId, int id, PatchFavoriteModel favorite);
}

abstract class LockWalletInfoRepository {
  Future<List<LockWalletInfoEntity>> getLockWalletInfo(CancelToken token, String walletAddress);
}

abstract class SolanaClientAddressRepository {
  Future<String> getProviderUrl(CancelToken token);
}

abstract class NftRepository {
  Future<List<NftModel>> getNftList(CancelToken token, String userId);
  Future<NftDetailModel> getNftDetail(CancelToken token, String mintAddress);
  Future<WalletNftTransferResponseModel> requestNftTransfer(CancelToken token, String userId, WalletNftTransferModel transferModel);
  Future<List<NftTransaction>> getNftTransactionsList(CancelToken token, String userId, int page, int size);
}
