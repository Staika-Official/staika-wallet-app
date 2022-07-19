import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart' as RxDart;
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/entity/wallet_fee_entity.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/price_calculator_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/manager/common/base_get_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/16
/// Time: 11:16 오전
class SendPriceController extends BaseGetXController {
  late OnEventSelectWalletItemModel onEventSelectWalletItem;
  late OnEventSelectSendModel onEventSelectSendItem;
  late OnEventSecretKey onEventSecretKey;

  final PriceCalculatorUseCase _useCase = PriceCalculatorUseCase();
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();

  final RxDouble maxValue = 0.0.obs;
  final RxString resultRx = RxString('0');
  final Rx<WalletItemModel> walletItem = Rx(WalletItemModel(priceInfo: PriceInfoModel()));
  final Rx<SendModel> sendItem = Rx(SendModel());
  final RxString secretKey = RxString('');
  final Rx<WalletFeeEntity> fee = Rx(const WalletFeeEntity());

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list..add(_walletsUseCase);
  }
  
  @override
  void onInit() {
    super.onInit();
    onEventSelectWalletItem = OnEventSelectWalletItemModel(walletItem);
    onEventSelectSendItem = OnEventSelectSendModel(sendItem);
    onEventSecretKey = OnEventSecretKey(secretKey);

    RxDart.ZipStream.zip3<WalletItemModel, SendModel, String, PriceEvent>(
        walletItem.stream,
        sendItem.stream,
        secretKey.stream,
        (wallet, send, secretKey) =>
            PriceEvent(itemModel: wallet, sendModel: send, secretKey: secretKey)).listen((value) {
              print("call");
      maxValue.value = double.parse(value.itemModel.balance.uiAmountString);
      _getFeeInfo(
          account: value.itemModel.publicKey,
          destination: value.sendModel.publicKey,
          secretKey: value.secretKey);
    });
  }

  void _getFeeInfo(
      {required String account, required String destination, required String secretKey}) async {
    final String? publicKey = await _localSaveUseCase.loadPublicKey();

    fee.value = await _walletsUseCase.getFee(
        wallet: publicKey!, account: account, destination: destination, password: secretKey);
  }

  

  void percentCalculator(String percent) {
    resultRx.value =
        _useCase.percentageCalculator(maxPrice: maxValue.toString(), percent: percent).toString();
  }

  void dotCalculator() {
    resultRx.value = _useCase.dotCalculator(currentValue: resultRx.value);
  }

  void lastStringRemove() {
    resultRx.value = _useCase.lastStringRemove(currentValue: resultRx.value);
  }

  void addStringNumber(String input) {
    resultRx.value = _useCase.addStringNumber(
        maxValue: maxValue.toString(), currentValue: resultRx.value, inputValue: input);
  }

  void initResultString() {
    resultRx.value = '0';
  }
}
