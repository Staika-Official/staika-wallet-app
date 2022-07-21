import 'package:get/get.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/entity/wallet_transfer_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

class SendCoinCompletionController extends BaseGetXController implements OnEventListener<PriceEvent>{
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  Rx<PriceEvent> priceEvent = Rx(PriceEvent(secretKey: '', sendModel: SendModel(), itemModel: WalletItemModel(priceInfo: PriceInfoModel())));

  @override
  void onInit() {
    super.onInit();
    RxEventBus.getInstance().oneEventRegisterListener(this);
  }

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_walletsUseCase);
  }

  void sendTransfer({required String account, required String destination, required String secretKey, required double amount}) async{
    final WalletTransferEntity entity = await _walletsUseCase.postTransfer(account: account, destination: destination, password: secretKey, amount:  amount);
  }

  @override
  void onEvent(PriceEvent e) {
    priceEvent.value = e;
    sendTransfer(account: priceEvent.value.itemModel.publicKey, destination: priceEvent.value.sendModel.publicKey, secretKey: priceEvent.value.secretKey, amount : priceEvent.value.amount);
  }
}