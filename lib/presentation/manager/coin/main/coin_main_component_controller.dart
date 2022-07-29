import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/member_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/common/number_format.dart';
import 'package:staika_app/presentation/manager/coin/wallet/base_coin_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/03
/// Time: 11:22 오전
class CoinComponentController extends BaseCoinGetXController {
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final MemberUseCase _memberUseCase = MemberUseCase();
  final Rx<MemberUserModel> user = Rx(MemberUserModel(id: 0));
  final Rx<WalletModel> walletModelItems = Rx(WalletModel(itemList: []));
  final RxBool isKRW = RxBool(false);
  final RxString currentSumPriceUI = RxString('0');
  final RefreshController refreshController = RefreshController(initialRefresh: false);
  late OnEventMemberUserModel _eventMemberUserModel;

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list
      ..add(_walletsUseCase)
      ..add(_memberUseCase);
  }

  Future<void> getWallets() async {
    _walletsUseCase.getWalletModels().then((value) {
      walletModelItems.value = value;
      refreshController.refreshCompleted();
    });
  }

  @override
  void onInit() {
    super.onInit();
    walletModelItems.listen((item) {
      setCurrentSumPriceUI(item.itemList);
    });
    _eventMemberUserModel = OnEventMemberUserModel(user);
  }

  @override
  void onClose() {
    _eventMemberUserModel.unregisterListener();
    super.onClose();
  }

  void setCurrentSumPriceUI(List<WalletItemModel> item) {
    currentSumPriceUI.value = '0';
    for (var element in item) {
      if (double.parse(element.balance.uiAmountString) != 0) {
        if (element.priceInfo.isNotEmpty) {
          currentSumPriceUI.value = NumberFormatUtil.getNumberToWon((double.parse(currentSumPriceUI.value) + element.priceInfo[currencyIndex.value].price), 4).toString();
        }
      }
    }
  }

  void setSwitchValue(bool value) {
    isKRW.value = value;
    setCurrencyIndex(value ? 1 : 0);
    setCurrentSumPriceUI(walletModelItems.value.itemList);
  }

  @override
  void onReady() async {
    super.onReady();
    getWallets();
    user.value = await initMemberInfo();
  }

  void next(WalletItemModel item) {
    final CurrencyType type = CurrencyType.values.where((element) => element.index == currencyIndex.value).first;
    item.currencyType = type;
    RxEventBus.getInstance().postOneEvent(item);
    Get.toNamed(Routes.coinDetail);
  }

  Future<MemberUserModel> initMemberInfo() async {
    MemberUserModel user = await _memberUseCase.getMemberUserInfo();
    return user;
  }
}
