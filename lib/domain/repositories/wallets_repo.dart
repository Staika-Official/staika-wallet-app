import 'package:staika_app/data/models/send_favorite_model.dart';
import 'package:staika_app/data/models/send_friend_search_model.dart';
import 'package:staika_app/data/models/send_recent_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/data/models/wallet_secretkey_model.dart';
import 'package:staika_app/domain/entity/favorites_entity.dart';
import 'package:staika_app/domain/entity/account_info_entity.dart';
import 'package:staika_app/domain/entity/price_Info_entity.dart';
import 'package:staika_app/domain/entity/transaction_entity.dart';
import 'package:staika_app/domain/entity/wallet_entity.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/07
/// Time: 3:53 오후
abstract class GetWalletsRepository {
  List<WalletModel> getWallets();
}

abstract class CreateWalletRepository {
  Future<WalletEntity> createWallet();
}

abstract class GetWalletSecretKeyRepository {
  Future<WalletSecretKeyModel> getWalletSecretKey();
}

abstract class PostWalletSecretKeyRepository {
  Future<void> postWalletSecretKey(WalletSecretKeyModel model);
}

abstract class GetAccountInfoRepository {
  Future<List<AccountInfoEntity>> getAccountInfo(String wallet);
}

abstract class GetPriceInfoRepository {
  Future<List<PriceInfoEntity>> getPriceInfo(String mint);
}

abstract class GetTransactionRepository {
  Future<List<TransactionEntity>> getTransactions(String wallet, String account);
}

abstract class SendRepository {
  List<SendFriendSearchModel> getFriendSearchData();
  Future<void> postFavorites(SendFavoriteModel favorite);
  Future<void> deleteFavorites(String address);
  Future<FavoritesEntity> getFavoritesEntity();
  List<SendRecentModel> getRecentList();
  List<SendRecentModel> getFavoriteList();
}
