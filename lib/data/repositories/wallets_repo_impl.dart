import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/entity/account_entity.dart';
import 'package:staika_app/domain/entity/account_info_entity.dart';
import 'package:staika_app/domain/entity/amount_entity.dart';
import 'package:staika_app/domain/entity/feeInfo_entity.dart';
import 'package:staika_app/domain/entity/price_Info_entity.dart';
import 'package:staika_app/domain/entity/token_info_entity.dart';
import 'package:staika_app/domain/entity/transaction_entity.dart';
import 'package:staika_app/domain/entity/wallet_info_entity.dart';
import 'package:staika_app/domain/repositories/wallets_repo.dart';


/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/07
/// Time: 3:54 오후
class WalletsRepositoryImpl implements GetWalletsRepository {
  @override
  List<WalletModel> getWallets() {
    return List<WalletModel>.empty();
  }
}

class WalletAccountInfoRepositoryImpl extends GetAccountInfoRepository {
  @override
  List<AccountInfoEntity> getAccountInfo() {
    return [
      const AccountInfoEntity(
          publicKey: 'CNTiAjxAuQbXzGw6EieEwaxo9ubEENRgrpVMyVkbfPJZ',
          owner: WalletInfoEntity(
              publicKey: '63Dj3oMqkAxUTTQrJBobpKmA1TXYa9U4emVpzeyENRn2',
              secretKey:
              '4fKKZAUA7F7ydW9qEWyTTGGecurNmj7UHRpwBpcxx5ZnXCJ39jJWBtZ1yBw5E17dbJ51pV1aQxda7CxCLQLSWfyk',
              address: 'string',
              memberIcon: 'string',
              memberEmail: 'string',
              favoritesName: 'favoritesName'),
          balance: AmountEntity(
              tokenInfo: TokenInfoEntity(
                  name: 'Solana',
                  decimals: 9,
                  logoURI:
                  'https://raw.githubusercontent.com/solana-labs/token-list/main/assets/mainnet/gr6V8YHjagNd4DvTBMrHY14GTu4b9CdFegQ7oCkvVNM/logo.png',
                  symbol: 'SOL'),
              amount: 7000000,
              uiAmountString: '0.07'),
          tokenInfo: TokenInfoEntity(
              name: 'Solana',
              logoURI:
              'https://raw.githubusercontent.com/solana-labs/token-list/main/assets/mainnet/gr6V8YHjagNd4DvTBMrHY14GTu4b9CdFegQ7oCkvVNM/logo.png',
              symbol: 'SOL',
              decimals: 9))
    ];
  }
}

class WalletPriceRepositoryImpl extends GetPriceInfoRepository {
  @override
  List<PriceInfoEntity> getPriceInfo() {
    return [
      const PriceInfoEntity(
          tokenInfo: TokenInfoEntity(
            symbol: 'SOL',
            name: 'Solana',
            logoURI:
            'https://raw.githubusercontent.com/solana-labs/token-list/main/assets/mainnet/gr6V8YHjagNd4DvTBMrHY14GTu4b9CdFegQ7oCkvVNM/logo.png',
            decimals: 9,
          ),
          priceInfo: PriceInfo())
    ];
  }
}


class WalletTransactionRepositoryImpl extends GetTransactionRepository {
  @override
  List<TransactionEntity> getTransactions() {
    return [
     const  TransactionEntity(
          signature: 'string',
          timestamp: '2022-05-25T08:31:44+09:00',
          type: 'IN',
          source: AccountEntity(
            publicKey: 'CNTiAjxAuQbXzGw6EieEwaxo9ubEENRgrpVMyVkbfPJZ',
            owner: WalletInfoEntity(
                address: 'string',
                memberIcon: 'string',
                memberName: 'string',
                memberEmail: 'string',
                favoritesName: 'string'
            ), tokenInfo: TokenInfoEntity(
            name: 'Solana',
            decimals: 9,
            logoURI: 'https://raw.githubusercontent.com/solana-labs/token-list/main/assets/mainnet/gr6V8YHjagNd4DvTBMrHY14GTu4b9CdFegQ7oCkvVNM/logo.png',
            symbol: 'SOL',
          ),
          ),
          destination: AccountEntity(
            publicKey: 'CNTiAjxAuQbXzGw6EieEwaxo9ubEENRgrpVMyVkbfPJZ',
            owner: WalletInfoEntity(
                address: 'string',
                memberIcon: 'string',
                memberName: 'string',
                memberEmail: 'string',
                favoritesName: 'string'
            ), tokenInfo: TokenInfoEntity(
            name: 'Solana',
            decimals: 9,
            logoURI: 'https://raw.githubusercontent.com/solana-labs/token-list/main/assets/mainnet/gr6V8YHjagNd4DvTBMrHY14GTu4b9CdFegQ7oCkvVNM/logo.png',
            symbol: 'SOL',
          ),
          ),
          amount: AmountEntity(tokenInfo: TokenInfoEntity(
            name: 'Solana',
            decimals: 9,
            logoURI: 'https://raw.githubusercontent.com/solana-labs/token-list/main/assets/mainnet/gr6V8YHjagNd4DvTBMrHY14GTu4b9CdFegQ7oCkvVNM/logo.png',
            symbol: 'SOL',
          ),amount: 7000000,uiAmountString: '0.007'),
          postBalance: AmountEntity(tokenInfo: TokenInfoEntity(
            name: 'Solana',
            decimals: 9,
            logoURI: 'https://raw.githubusercontent.com/solana-labs/token-list/main/assets/mainnet/gr6V8YHjagNd4DvTBMrHY14GTu4b9CdFegQ7oCkvVNM/logo.png',
            symbol: 'SOL',
          ),amount: 7000000,uiAmountString: '0.007'),
          fee: FeeInfoEntity(transferFee: AmountEntity(
              tokenInfo: TokenInfoEntity(
                name: 'Solana',
                decimals: 9,
                logoURI: 'https://raw.githubusercontent.com/solana-labs/token-list/main/assets/mainnet/gr6V8YHjagNd4DvTBMrHY14GTu4b9CdFegQ7oCkvVNM/logo.png',
                symbol: 'SOL',
              ),amount: 5000,uiAmountString: '0.0000005'
          ),createAccountFee: AmountEntity(
              tokenInfo: TokenInfoEntity(
                name: 'Solana',
                decimals: 9,
                logoURI: 'https://raw.githubusercontent.com/solana-labs/token-list/main/assets/mainnet/gr6V8YHjagNd4DvTBMrHY14GTu4b9CdFegQ7oCkvVNM/logo.png',
                symbol: 'SOL',
              ),amount: 2039280,uiAmountString: '0.00203928'
          ))
      )
    ];
  }

}
