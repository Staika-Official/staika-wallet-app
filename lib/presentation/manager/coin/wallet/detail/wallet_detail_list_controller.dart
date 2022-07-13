/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/16
/// Time: 11:19 오전
import 'package:get/get.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/entity/transaction_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class WalletDetailListController extends BaseGetXController implements OnEventListener {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final RxList<TransactionEntity> list = RxList<TransactionEntity>();
  final Rx<WalletItemModel> walletItem = Rx(WalletItemModel(priceInfo: PriceInfoModel()));

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_walletsUseCase);
  }
@override
  void onInit() {
    super.onInit();
    RxEventBus.getInstance().oneEventRegisterListener(this);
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

  @override
  void onEvent(e) {
    walletItem.value = e;
  }
}
