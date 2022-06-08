import 'package:staika_app/data/models/test_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/entities/wallet_entity.dart';
import 'package:staika_app/domain/repositories/get_wallets_repo.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/07
/// Time: 3:54 오후
class GetWalletsRepositoryImpl implements GetWalletsRepository {
  @override
  List<WalletModel> getWallets() {
    return [
      WalletModel(
          name: '비트코인',
          nameIcon: 'assets/images/bit_img.png',
          price: '854.386',
          exchange: '287,999,000',
          unit: 'BTC',
          isNew: true,
          currentExchange: '37,930,000',
          stateRate: '2.38',
          isUp: true),
      WalletModel(
          name: '이더리움',
          nameIcon: 'assets/images/ether.png',
          unit: 'ETH',
          exchange: '28,888',
          price: '42.8886',
          isNew: false,
          currentExchange: '60,000',
          stateRate: '2.39',
          isUp: true),
      WalletModel(
          name: '솔라나',
          nameIcon: 'assets/images/sola.png',
          unit: 'SOL',
          exchange: '128,888',
          price: '42.886',
          isNew: false,
          currentExchange: '62,700',
          stateRate: '1.79',
          isUp: false),
      WalletModel(
          name: '리플',
          nameIcon: 'assets/images/ripal.png',
          unit: 'XRP',
          exchange: '12,888',
          price: '4,080',
          isNew: false,
          currentExchange: '519.2',
          stateRate: '10.3',
          isUp: true)
    ];
  }

  List<WalletEntity> getWall() {
    return [
      const TestModel(
          name: '비트코인',
          nameIcon: 'assets/images/bit_img.png',
          price: '854.386',
          exchange: '287,999,000',
          unit: 'BTC',
          isNew: true,
          currentExchange: '37,930,000',
          stateRate: '2.38',
          isUp: true),
      const TestModel(
          name: '이더리움',
          nameIcon: 'assets/images/ether.png',
          unit: 'ETH',
          exchange: '28,888',
          price: '42.8886',
          isNew: false,
          currentExchange: '60,000',
          stateRate: '2.39',
          isUp: true),
      const TestModel(
          name: '솔라나',
          nameIcon: 'assets/images/sola.png',
          unit: 'SOL',
          exchange: '128,888',
          price: '42.886',
          isNew: false,
          currentExchange: '62,700',
          stateRate: '1.79',
          isUp: false),
      const TestModel(
          name: '리플',
          nameIcon: 'assets/images/ripal.png',
          unit: 'XRP',
          exchange: '12,888',
          price: '4,080',
          isNew: false,
          currentExchange: '519.2',
          stateRate: '10.3',
          isUp: true)
    ];
  }
}
