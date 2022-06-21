/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/16
/// Time: 11:19 오전
import 'package:get/get.dart';
import 'package:staika_app/domain/entity/transaction_entity.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';


class WalletDetailListController extends GetxController {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
   final RxList<TransactionEntity> list = RxList<TransactionEntity>();

  @override
  void onReady() {
    getDetailList();
  }

   getDetailList(){
    list.value = _walletsUseCase.getTransactions().obs;

  }
}