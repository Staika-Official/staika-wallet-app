import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/repositories/get_wallets_repo.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/07
/// Time: 3:54 오후
class GetWalletsRepositoryImpl implements GetWalletsRepository {

  @override
  List<WalletModel> getWallets() {
    return [
      WalletModel(name: '비트코인',nameIcon: 'assets/images/bit_img.png',price: '854.386',exchange: '287,999,000',unit: 'BTC'),
      WalletModel(name: '이더리움',nameIcon: 'assets/images/ether.png',unit: 'ETH',exchange: '28,888',price: '42.8886'),
      WalletModel(name: '솔라나',nameIcon: 'assets/images/sola.png',unit: 'SOL',exchange: '128,888',price: '42.886'),
      WalletModel(name: '리플',nameIcon: 'assets/images/ripal.png',unit: 'XRP',exchange: '12,888',price: '4,080')
    ];
  }

}