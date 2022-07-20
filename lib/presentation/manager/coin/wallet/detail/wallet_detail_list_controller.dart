import 'package:get/get.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/entity/transaction_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/16
/// Time: 11:19 오전
class WalletDetailListController extends BaseGetXController implements OnEventListener<WalletItemModel> {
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

  _getDetailList() async {
    if (walletItem.value.publicKey.isNotEmpty) {
      // final String wallet = '63Dj3oMqkAxUTTQrJBobpKmA1TXYa9U4emVpzeyENRn2';
      final LocalSaveUseCase localSaveUseCase = LocalSaveUseCase();

      final String? wallet =  await localSaveUseCase.loadPublicKey();
      final String account = walletItem.value.publicKey;
      // final String account = '63Dj3oMqkAxUTTQrJBobpKmA1TXYa9U4emVpzeyENRn2';
      if (wallet == null) {
        return;
      }
      list.value = await _walletsUseCase.getTransactions(wallet: wallet, account: account);
    }
  }

  @override
  void onEvent(WalletItemModel e) {
    walletItem.value = e;
    _getDetailList();
  }
  void isCertifiedCheck(Function(bool isCertified) item) async{
    final LocalSaveUseCase useCase = LocalSaveUseCase();
    var isCertified = await useCase.loadIsCertified();
    item(isCertified);
  }
}
