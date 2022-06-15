
import 'package:get/get.dart';
import 'package:staika_app/data/models/coin_main_profile_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/data/repositories/profile_repo_impl.dart';
import 'package:staika_app/data/repositories/wallets_repo_impl.dart';


/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/03
/// Time: 11:22 오전
class CoinComponentController extends GetxController {
  final WalletsRepositoryImpl _walletsRepositoryImpl = WalletsRepositoryImpl();
  final ProfileRepositoryImpl _profileRepositoryImpl = ProfileRepositoryImpl();
  final Rx<WalletModel> _selectModel = Rx<WalletModel>(WalletModel());



  List<WalletModel> getWallets() {
    return _walletsRepositoryImpl.getWallets();
  }

  CoinMainProfileModel getProfile() {
    return _profileRepositoryImpl.getProfile();
  }

  WalletModel getSelectModel() {
    return _selectModel.value;
  }

  void selectModelItem(WalletModel item) {
    _selectModel(WalletModel(
        name: item.name,
        nameIcon: item.nameIcon,
        price: item.price,
        exchange: item.exchange,
        unit: item.unit,
        isNew: item.isNew,
        currentExchange: item.currentExchange,
        stateRate: item.stateRate,
        isUp: item.isUp));
  }
}
