import 'package:get/get.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/data/models/estimated_fee_info_model.dart';
import 'package:staika_app/data/models/nft_detail_model.dart';
import 'package:staika_app/data/models/nft_model.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_info_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/price_event_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/components/mixin/scroll_controller_mixin.dart';
import 'package:staika_app/presentation/manager/coin/wallet/base_coin_controller.dart';

class NftItemDetailController extends BaseCoinGetXController with ScrollControllerMixin implements OnEventListener<WalletInfoModel> {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final PriceEventUseCase _priceEventUseCase = PriceEventUseCase();
  final Rxn<NftDetailModel> nftItem = Rxn(null);
  final RxBool triggerSendDialog = RxBool(false);
  final Rx<SendModel> sendModel = Rx(SendModel(publicKey: ''));
  final Rx<EstimatedFeeInfoModel> estimatedFeeInfo = Rx(EstimatedFeeInfoModel(amount: 0, uiAmountString: '0'));

  RxBool get hasInsufficientBalance {
    return RxBool((walletItem.value?.amount ?? 0) < estimatedFeeInfo.value.amount);
  }

  @override
  List<BaseUseCase> creationUseCase() {
    return [_walletsUseCase, _priceEventUseCase];
  }

  @override
  void onEvent(WalletInfoModel walletInfo) {
    walletItem.value = walletInfo;
  }

  @override
  void onInit() {
    super.onInit();
    RxEventBus.getInstance().oneEventRegisterListener<WalletInfoModel>(this);
  }

  @override
  void onReady() {
    super.onReady();
    NftModel model = Get.arguments['nftItem'] as NftModel;

    getNftDetail(model.mintAddress!);
  }

  Future<void> getNftDetail(String mintAddress) async {
    try {
      nftItem.value = await _walletsUseCase.getNftDetail(mintAddress);

    } catch(e){
      print(e);
    }
  }

  String getAttributeName(String attribute) {
    switch (attribute) {
      case 'Name':
        return 'Name';
      case 'Series':
        return 'Series';
      case 'Set':
        return 'Set';
      case 'Category':
        return 'Category';
      case 'Grade':
        return 'Grade';
      case 'Go profit':
        return 'Go profit';
      case 'Durability':
        return 'Durability';
      case 'Stamina':
        return 'Stamina';
      case 'Luck':
        return 'Luck';
      default:
        return '';
    }
  }

  void moveToSend() async {
    try {
      sendModel.value = await Get.toNamed(Routes.coinSend, arguments: {'isNft': true});
      try {
        estimatedFeeInfo.value = await _priceEventUseCase.getEstimatedFee(symbol: 'NFT', destination: sendModel.value.publicKey);
        triggerSendDialog.value = true;
      } catch (e) {
        sendErrorMessage(e as String);
      }
    } catch (e) {
      print(e);
    }
  }

  void next() {
    RxEventBus.getInstance().postOneEvent(SendNftEvent(sendModel: sendModel.value, nftItem: nftItem.value!, walletItem: walletItem.value!, feeEntity: estimatedFeeInfo.value));
    Get.toNamed(Routes.coinPassword, arguments: {'isNft': true});
  }
}
