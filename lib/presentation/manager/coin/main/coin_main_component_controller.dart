import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/member_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/common/number_format.dart';
import 'package:staika_app/presentation/manager/coin/wallet/base_coin_controller.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/03
/// Time: 11:22 오전
class CoinComponentController extends BaseCoinGetXController {
  final LocalSaveUseCase _localSaveUseCase = LocalSaveUseCase();
  final WalletsUseCase _walletsUseCase = WalletsUseCase();
  final MemberUseCase _memberUseCase = MemberUseCase();
  final Rx<MemberUserModel> user = Rx(MemberUserModel(id: 0));
  final Rx<WalletModel> walletModelItems = Rx(WalletModel(itemList: []));
  final RxBool startAnimation = RxBool(false);
  final Rxn<AnimationController> switchAnimation = Rxn();

  RxBool get isKRW {
    return RxBool(currency.value.name == 'krw');
  }

  final RxString currentSumPriceUI = RxString('0');
  late OnEventMemberUserModel _eventMemberUserModel;
  late OnEventCurrency _eventCurrency;

  @override
  List<BaseUseCase> creationUseCase(List<BaseUseCase> list) {
    return list
      ..add(_walletsUseCase)
      ..add(_memberUseCase);
  }

  Future<void> getWallets() async {
    walletModelItems.value = WalletModel(itemList: []);
    _walletsUseCase.getWalletModels().then((value) {
      walletModelItems.value = value;
      update();
    }, onError: (error) {
      sendErrorMessage(error);
    });
  }

  @override
  void onInit() async {
    super.onInit();
    walletModelItems.listen((item) {
      setCurrentSumPriceUI(item.itemList, currency.value);
    });
    _eventMemberUserModel = OnEventMemberUserModel(user);
    _eventCurrency = OnEventCurrency(currency);
    currency.value = await _localSaveUseCase.loadDisplayCurrency();
    ever(currency, (value) {
      setCurrentSumPriceUI(walletModelItems.value.itemList, value as Currency);
    });
  }

  @override
  void onClose() {
    _eventMemberUserModel.unregisterListener();
    _eventCurrency.unregisterListener();
    super.onClose();
  }

  void setCurrentSumPriceUI(List<WalletItemModel> item, Currency currency) {
    currentSumPriceUI.value = '0';
    currentSumPriceUI.value = item
        .map((e) {
          e.currency = currency;
          return e;
        }).where((element) => double.parse(element.balance.uiAmountString) != 0)
        .where((element) => element.priceInfo.isNotEmpty)
        .fold<String>(
            currentSumPriceUI.value,
            (previousValue, element) => NumberFormatUtil.getNumberToWon(
                double.parse(previousValue) + element.priceInfo[currencyIndex.value].price, 4))
        .toString();

    ///todo: 위에거 동작안하면 이거 풀어보세요
    // for (var element in item) {
    //   element.currency = currency;
    //   if (double.parse(element.balance.uiAmountString) != 0) {
    //     if (element.priceInfo.isNotEmpty) {
    //       currentSumPriceUI.value = NumberFormatUtil.getNumberToWon(
    //           (double.parse(currentSumPriceUI.value) +
    //               element.priceInfo[currencyIndex.value].price), 4)
    //           .toString();
    //     }
    //   }
    // }
  }

  void setSwitchValue(bool value) {
    currency.value = value ? Currency.krw : Currency.usd;
    _localSaveUseCase.saveDisplayCurrency(currency: currency.value);
    switchAnimation.value!.reset();
    switchAnimation.value!.forward();
  }

  @override
  void onReady() async {
    super.onReady();
    getWallets();
    user.value = await initMemberInfo();
  }

  void next(WalletItemModel item) {
    RxEventBus.getInstance().postOneEvent(item);
    Get.toNamed(Routes.coinDetail);
  }

  Future<MemberUserModel> initMemberInfo() async {
    MemberUserModel user = await _memberUseCase.getMemberUserInfo();
    if (user.nickname == '' || user.nickname == user.email) user.nickname = await _memberUseCase.nickname;
    return user;
  }
}
