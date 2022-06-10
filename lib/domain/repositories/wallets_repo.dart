import 'package:staika_app/data/models/wallet_model.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/07
/// Time: 3:53 오후
abstract class GetWalletsRepository{
  List<WalletModel> getWallets();
}