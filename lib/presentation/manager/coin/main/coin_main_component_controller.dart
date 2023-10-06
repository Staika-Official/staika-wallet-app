import 'dart:async';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/constants/route_names.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/core/event/on_event/on_event_listener_impl.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/use_cases/base_usecase.dart';
import 'package:staika_app/domain/use_cases/local_save_usecase.dart';
import 'package:staika_app/domain/use_cases/member_usecase.dart';
import 'package:staika_app/domain/use_cases/wallets_usecase.dart';
import 'package:staika_app/presentation/common/number_format.dart';
import 'package:staika_app/presentation/l10n/l10n.dart';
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
  final Rx<SendCoinCompletionEvent> _isReloading = Rx(SendCoinCompletionEvent());
  final Rxn<AnimationController> switchAnimation = Rxn();

  RxBool get isKRW {
    return RxBool(currency.value.name == 'krw');
  }

  final RxString currentSumPriceUI = RxString('0');
  late OnEventMemberUserModel _eventMemberUserModel;
  late OnEventCurrency _eventCurrency;
  late OnEventSendCompletion _onEventSendCompletion;

  @override
  List<BaseUseCase> creationUseCase() {
    return [_walletsUseCase, _memberUseCase];
  }

  Future<void> getWallets() async {
    walletModelItems.value = WalletModel(itemList: []);
    _walletsUseCase.getWalletModels().then((value) {
      walletModelItems.value = value;
      update();
    }, onError: (error) {
      if (error == Lang.current.no_wallet_error) {
        _localSaveUseCase.saveSignInStep(step: SignInStep.password);
        Get.offAllNamed(Routes.joinCreationWalletPassword);
        return;
      }
      sendErrorMessage(error);
    });
  }

  @override
  void onInit() async {
    super.onInit();
    addStreamSubscription('walletModelItems', walletModelItems.listen((item) {
      setCurrentSumPriceUI(item.itemList, currency.value);
    }));
    _eventMemberUserModel = OnEventMemberUserModel(user);
    _eventCurrency = OnEventCurrency(currency);
    _onEventSendCompletion = OnEventSendCompletion(_isReloading);
    currency.value = await _localSaveUseCase.loadDisplayCurrency();

    ever(currency, (value) {
      setCurrentSumPriceUI(walletModelItems.value.itemList, value as Currency);
    });

    addStreamSubscription('_isReloading', _isReloading.listen((value) {
      getWallets();
    }));
  }

  @override
  void onClose() {
    _eventMemberUserModel.unregisterListener();
    _eventCurrency.unRegisterListener();
    _onEventSendCompletion.unRegisterListener();
    super.onClose();
  }

  void setCurrentSumPriceUI(List<WalletItemModel> item, Currency currency) {
    currentSumPriceUI.value = '0';

    currentSumPriceUI.value = item
        .map((e) {
          e.currency = currency;
          return e;
        })
        .where((element) => double.parse(element.balance.uiAmountString) != 0)
        .where((element) => element.priceInfo.isNotEmpty)
        .fold<String>(currentSumPriceUI.value, (previousValue, element) {
          return NumberFormatUtil.getNumberToCommaFromCurrency(
              double.parse(previousValue.replaceAll(',', '')) + element.priceInfo[currencyIndex.value].price * double.parse(element.balance.uiAmountString), currency);
        })
        .toString();
  }

  void setSwitchValue(bool value) {
    currency.value = value ? Currency.krw : Currency.usd;
    _localSaveUseCase.saveDisplayCurrency(currency: currency.value);
    switchAnimation.value?.reset();
    switchAnimation.value?.forward();
  }

  @override
  void onReady() async {
    super.onReady();
    getNetworkDataHelper().multiExecute((ct) => [getWallets(), initMemberInfo()], (resultList) {
      user.value = resultList[1];
    }, error: (error) => sendErrorMessage(error));
  }

  void next(WalletItemModel item) {
    if (!item.tokenInfo.name.contains('#')) {
      RxEventBus.getInstance().postOneEvent(item);
      Get.toNamed(Routes.coinDetail);
    } else {
      Fluttertoast.showToast(msg: Lang.current.locked_up_token_no_detail);
    }
  }

  Future<MemberUserModel> initMemberInfo() async {
    final Completer<MemberUserModel> completer = Completer();
    _memberUseCase.getMemberUserInfo().then((value) => completer.complete(value), onError: (error) => sendErrorMessage(error));
    return completer.future;
  }
}
