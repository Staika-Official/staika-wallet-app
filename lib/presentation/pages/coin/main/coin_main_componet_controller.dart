import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/coin_main_profile_model.dart';
import 'package:staika_app/data/models/test_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/data/repositories/get_profile_repo_impl.dart';
import 'package:staika_app/data/repositories/get_wallets_repo_impl.dart';
import 'package:staika_app/domain/entities/wallet_entity.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/03
/// Time: 11:22 오전
class CoinComponentController extends GetxController {
  final GetWalletsRepositoryImpl _walletsRepositoryImpl = GetWalletsRepositoryImpl();
  final GetProfileRepositoryImpl _profileRepositoryImpl = GetProfileRepositoryImpl();

  List<WalletEntity> getWalletsFreezed() {
    return _walletsRepositoryImpl.getWall();
  }
  List<WalletModel> getWallets() {
    return _walletsRepositoryImpl.getWallets();
  }
  CoinMainProfileModel getProfile() {
    return _profileRepositoryImpl.getProfile();
  }


}