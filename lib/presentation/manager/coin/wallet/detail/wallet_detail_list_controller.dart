/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/16
/// Time: 11:19 오전
import 'package:get/get.dart';
import 'package:staika_app/domain/entity/transaction_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class WalletDetailListController extends BaseGetXController {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final RxList<TransactionEntity> list = RxList<TransactionEntity>();

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_walletsUseCase);
  }

  @override
  void onReady() {
    super.onReady();
    getDetailList();
    print("onReady = ${Get.currentRoute}");
  }

  getDetailList() async{
    list.value = await _walletsUseCase.getTransactions();
  }
}
