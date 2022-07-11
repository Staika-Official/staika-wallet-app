import 'package:staika_app/data/models/send_favorite_model.dart';
import 'package:staika_app/data/models/send_friend_search_model.dart';
import 'package:staika_app/data/models/send_recent_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/data/models/wallet_secretkey_moel.dart';
import 'package:staika_app/data/repositories/base_repository_jmpl.dart';
import 'package:staika_app/domain/entity/favorites_entity1.dart';
import 'package:staika_app/domain/entity/account_entity.dart';
import 'package:staika_app/domain/entity/account_info_entity.dart';
import 'package:staika_app/domain/entity/amount_entity.dart';
import 'package:staika_app/domain/entity/feeInfo_entity.dart';
import 'package:staika_app/domain/entity/price_Info_entity.dart';
import 'package:staika_app/domain/entity/token_info_entity.dart';
import 'package:staika_app/domain/entity/transaction_entity.dart';
import 'package:staika_app/domain/entity/wallet_entitiy.dart';
import 'package:staika_app/domain/entity/wallet_info_entity.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/07
/// Time: 3:54 오후
class WalletsRepositoryImpl extends BaseRepository implements GetWalletsRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  List<WalletModel> getWallets() {
    return List<WalletModel>.empty();
  }
}

class PostWalletSecretKeyRepositoryImpl extends BaseRepository implements PostWalletSecretKeyRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  Future<void> postWalletSecretKey(String wallet, WalletSecretKeyModel model) {
    return getAPIClient().postSecretKey(wallet, model);
  }
}

class CreateWalletRepositoryImpl extends BaseRepository implements CreateWalletRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  Future<WalletEntity> createWallet() {
    return getAPIClient().postWallet();
  }
}

class WalletAccountInfoRepositoryImpl extends BaseRepository implements GetAccountInfoRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  List<AccountInfoEntity> getAccountInfo() {
    return [
      const AccountInfoEntity(
          publicKey: 'CNTiAjxAuQbXzGw6EieEwaxo9ubEENRgrpVMyVkbfPJZ',
          owner: WalletInfoEntity(
              publicKey: '63Dj3oMqkAxUTTQrJBobpKmA1TXYa9U4emVpzeyENRn2',
              secretKey: '4fKKZAUA7F7ydW9qEWyTTGGecurNmj7UHRpwBpcxx5ZnXCJ39jJWBtZ1yBw5E17dbJ51pV1aQxda7CxCLQLSWfyk',
              address: 'string',
              memberIcon: 'string',
              memberEmail: 'string',
              favoritesName: 'favoritesName'),
          balance: AmountEntity(
              tokenInfo: TokenInfoEntity(
                  name: 'Solana',
                  decimals: 9,
                  logoURI: 'https://raw.githubusercontent.com/solana-labs/token-list/main/assets/mainnet/gr6V8YHjagNd4DvTBMrHY14GTu4b9CdFegQ7oCkvVNM/logo.png',
                  symbol: 'SOL'),
              amount: 7000000,
              uiAmountString: '0.07'),
          tokenInfo: TokenInfoEntity(
              name: 'Solana', logoURI: 'https://raw.githubusercontent.com/solana-labs/token-list/main/assets/mainnet/gr6V8YHjagNd4DvTBMrHY14GTu4b9CdFegQ7oCkvVNM/logo.png', symbol: 'SOL', decimals: 9))
    ];
  }
}

class WalletPriceRepositoryImpl extends BaseRepository implements GetPriceInfoRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  List<PriceInfoEntity> getPriceInfo() {
    return [
      const PriceInfoEntity(
          tokenInfo: TokenInfoEntity(
            symbol: 'SOL',
            name: 'Solana',
            logoURI: 'https://raw.githubusercontent.com/solana-labs/token-list/main/assets/mainnet/gr6V8YHjagNd4DvTBMrHY14GTu4b9CdFegQ7oCkvVNM/logo.png',
            decimals: 9,
          ),
          priceInfo: PriceInfo())
    ];
  }
}

class WalletTransactionRepositoryImpl extends BaseRepository implements GetTransactionRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  List<TransactionEntity> getTransactions() {
    return [
      const TransactionEntity(
          signature: 'string',
          timestamp: '2022-05-25T08:31:44+09:00',
          type: 'IN',
          source: AccountEntity(
            publicKey: 'CNTiAjxAuQbXzGw6EieEwaxo9ubEENRgrpVMyVkbfPJZ',
            owner: WalletInfoEntity(address: 'string', memberIcon: 'string', memberName: 'string', memberEmail: 'string', favoritesName: 'string'),
            tokenInfo: TokenInfoEntity(
              name: 'Solana',
              decimals: 9,
              logoURI: 'https://raw.githubusercontent.com/solana-labs/token-list/main/assets/mainnet/gr6V8YHjagNd4DvTBMrHY14GTu4b9CdFegQ7oCkvVNM/logo.png',
              symbol: 'SOL',
            ),
          ),
          destination: AccountEntity(
            publicKey: 'CNTiAjxAuQbXzGw6EieEwaxo9ubEENRgrpVMyVkbfPJZ',
            owner: WalletInfoEntity(address: 'string', memberIcon: 'string', memberName: 'string', memberEmail: 'string', favoritesName: 'string'),
            tokenInfo: TokenInfoEntity(
              name: 'Solana',
              decimals: 9,
              logoURI: 'https://raw.githubusercontent.com/solana-labs/token-list/main/assets/mainnet/gr6V8YHjagNd4DvTBMrHY14GTu4b9CdFegQ7oCkvVNM/logo.png',
              symbol: 'SOL',
            ),
          ),
          amount: AmountEntity(
              tokenInfo: TokenInfoEntity(
                name: 'Solana',
                decimals: 9,
                logoURI: 'https://raw.githubusercontent.com/solana-labs/token-list/main/assets/mainnet/gr6V8YHjagNd4DvTBMrHY14GTu4b9CdFegQ7oCkvVNM/logo.png',
                symbol: 'SOL',
              ),
              amount: 7000000,
              uiAmountString: '0.007'),
          postBalance: AmountEntity(
              tokenInfo: TokenInfoEntity(
                name: 'Solana',
                decimals: 9,
                logoURI: 'https://raw.githubusercontent.com/solana-labs/token-list/main/assets/mainnet/gr6V8YHjagNd4DvTBMrHY14GTu4b9CdFegQ7oCkvVNM/logo.png',
                symbol: 'SOL',
              ),
              amount: 7000000,
              uiAmountString: '0.007'),
          fee: FeeInfoEntity(
              transferFee: AmountEntity(
                  tokenInfo: TokenInfoEntity(
                    name: 'Solana',
                    decimals: 9,
                    logoURI: 'https://raw.githubusercontent.com/solana-labs/token-list/main/assets/mainnet/gr6V8YHjagNd4DvTBMrHY14GTu4b9CdFegQ7oCkvVNM/logo.png',
                    symbol: 'SOL',
                  ),
                  amount: 5000,
                  uiAmountString: '0.0000005'),
              createAccountFee: AmountEntity(
                  tokenInfo: TokenInfoEntity(
                    name: 'Solana',
                    decimals: 9,
                    logoURI: 'https://raw.githubusercontent.com/solana-labs/token-list/main/assets/mainnet/gr6V8YHjagNd4DvTBMrHY14GTu4b9CdFegQ7oCkvVNM/logo.png',
                    symbol: 'SOL',
                  ),
                  amount: 2039280,
                  uiAmountString: '0.00203928')))
    ];
  }
}

class SendRepositoryImpl extends BaseRepository implements SendRepository {
  @override
  BaseUrl baseUrl = BaseUrl.wallet;

  @override
  List<SendFriendSearchModel> getFriendSearchData() {
    return [
      SendFriendSearchModel(idx: 0, profileImage: 'assets/images/coin_main_profile.png', memberName: '당근이 아빠님', memberEmail: 'acda@aslfkjsdf.com', address: ''),
      SendFriendSearchModel(idx: 1, profileImage: 'assets/images/img_default_friends.png', memberName: '강민주1님', memberEmail: 'bcda@slfkjsdf.com', address: ''),
      SendFriendSearchModel(idx: 2, profileImage: 'assets/images/coin_main_profile.png', memberName: '강민주2님', memberEmail: 'vcda@aslfkjsdf.com', address: ''),
      SendFriendSearchModel(idx: 3, profileImage: 'assets/images/img_default_friends.png', memberName: '강민주3님', memberEmail: 'dcda@aslfkjsdf.com', address: ''),
    ];
  }

  @override
  Future<void> postFavorites(SendFavoriteModel favorite) async {
    ///ex
    // getAPIClient(needToken: true).postFavorites(favorite);
  }

  @override
  Future<void> deleteFavorites(String address) async {
    // getAPIClient(needToken: true).deleteFavorites(address);
  }

  ///최근 조회 UI에 사용될 모델
  @override
  List<SendRecentModel> getRecentList() {
    return [
      SendRecentModel(idx: 1, viewType: 1, address: 'asdqlksxv0192839r502028382901...', profileImage: 'assets/images/coin_main_profile.png'),
      SendRecentModel(idx: 2, viewType: 2, address: 'sdkjasjkfjskjalaQSXSFJAsjk1234sDEFSA...', profileImage: 'assets/images/img_default_friends.png'),
      SendRecentModel(idx: 3, viewType: 3, memberName: '강민주2님', memberEmail: 'acda@aslfkjsdf.com', profileImage: 'assets/images/ether.png'),
    ];
  }

  ///실제 즐겨찾기 및 최근조회 API Data
  @override
  Future<FavoritesEntity> getFavoritesEntity() {
    return Future.value(const FavoritesEntity(favorites: [const FavoriteEntity()], recentEntries: [RecentEntity()]));
  }

  ///즐겨찾기 UI에 사용될 모델
  @override
  List<SendRecentModel> getFavoriteList() {
    return [
      SendRecentModel(idx: 1, viewType: 1, address: 'asdqlksxv0192839r502028382901...', profileImage: 'assets/images/coin_main_profile.png'),
      SendRecentModel(idx: 2, viewType: 3, memberName: '당근이 아빠님', memberEmail: 'acda@aslfkjsdf.com', profileImage: 'assets/images/img_default_friends.png'),
      SendRecentModel(idx: 3, viewType: 3, memberName: '강민주2님', memberEmail: 'acda@aslfkjsdf.com', profileImage: 'assets/images/img_default_friends.png'),
    ];
  }
}
