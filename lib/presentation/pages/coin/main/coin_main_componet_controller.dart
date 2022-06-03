import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:staika_app/data/models/wallet_model.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/03
/// Time: 11:22 오전
class CoinComponentController extends GetxController {
  List<WalletModel> walletItems = [WalletModel(name: 'Staika',price: 100,unit: 'STIK'),WalletModel(name: 'Solana',unit: 'SOL',price: 100)];



}