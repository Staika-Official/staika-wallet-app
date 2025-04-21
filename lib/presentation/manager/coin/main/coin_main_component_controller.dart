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
import 'package:staika_app/data/models/wallet_info_model.dart';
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
  final RxList<WalletInfoModel> walletList = RxList.empty();
  final RxBool startAnimation = RxBool(false);
  final Rx<SendCompletionEvent> _isReloading = Rx(SendCompletionEvent());
  final Rx<RefreshWalletEvent> _isRefreshingWallet = Rx(RefreshWalletEvent(wallet: WalletInfoModel()));
  final Rxn<AnimationController> switchAnimation = Rxn();
  final RxDouble scale = RxDouble(1);

  RxBool get isKRW {
    return RxBool(appCurrencySetting.value.name == 'krw');
  }

  RxString get currentSumPriceUI {
    double sum = walletList.fold(0, (previousValue, WalletInfoModel token) => previousValue + (double.parse(token.uiAmountString!) * token.quotes![currencyIndex.value].price!));
    return RxString(NumberFormatUtil.getNumberToCommaFromCurrency(sum, appCurrencySetting.value));
  }

  late OnEventMemberUserModel _eventMemberUserModel;
  late OnEventSendCompletion _onEventSendCompletion;
  late OnEventRefreshWallet _onEventRefreshWallet;

  @override
  List<BaseUseCase> creationUseCase() {
    return [_walletsUseCase, _memberUseCase];
  }

  @override
  void onInit() async {
    super.onInit();

    _eventMemberUserModel = OnEventMemberUserModel(user);
    _onEventSendCompletion = OnEventSendCompletion(_isReloading);
    _onEventRefreshWallet = OnEventRefreshWallet(_isRefreshingWallet);

    addStreamSubscription('_isReloading', _isReloading.listen((value) {
      getWallets(isReloading: true);
    }));

    addStreamSubscription('_isRefreshingWallet', _isRefreshingWallet.listen((value) async {
      await getWallets(isReloading: true);
      final WalletInfoModel updatedWallet = walletList.singleWhere((wallet) => wallet.symbol == value.wallet.symbol);
      RxEventBus.getInstance().postEvent(UpdateWalletEvent(wallet: updatedWallet));
    }));
  }

  @override
  void onReady() async {
    super.onReady();
    getNetworkDataHelper().multiExecute(
      (ct) => [getWallets(), initMemberInfo()],
      (resultList) {
        if (resultList[0] != null) {
          walletList.clear();
          walletList.addAll(resultList[0]);
        } else {
          getNetworkDataHelper().execute((ct) => getWallets(), (dynamic list) {
            walletList.clear();
            walletList.addAll(list);
          });
        }
        user.value = resultList[1];
      },
      isOverLapCheck: false,
      errorCallback: (error) async {
        if (error['errorCode'] == 'NOT_FOUND_WALLET') {
          await _localSaveUseCase.saveSignInStep(step: SignInStep.password);
          // Get.offAllNamed(Routes.joinCreationWalletPassword);
          Get.offAllNamed(Routes.webWallet);
        } else {
          sendErrorMessage(error['errorMessage'] ?? error['message']);
        }
      },
    );
  }

  @override
  void onClose() {
    _eventMemberUserModel.unregisterListener();
    _onEventSendCompletion.unRegisterListener();
    _onEventRefreshWallet.unRegisterListener();
    super.onClose();
  }

  Future<List<WalletInfoModel>?> getWallets({bool? isReloading}) async {
    final Completer<List<WalletInfoModel>?> completer = Completer();
    _walletsUseCase.getWalletModels(errorCallback: (error) async {
      if (isReloading != null && isReloading) {
        if (error['errorCode'] == 'NOT_SUPPORT_WALLET') {
          sendErrorMessage(error['errorMessage']);
        } else if (error['errorCode'] == 'NOT_FOUND_WALLET') {
          await _localSaveUseCase.saveSignInStep(step: SignInStep.password);
          // Get.offAllNamed(Routes.joinCreationWalletPassword);
          Get.offAllNamed(Routes.webWallet);
        }
        completer.complete(null);
      } else {
        completer.completeError(error);
      }
    }).then((List<WalletInfoModel>? list) {
      if (list == null) {
        completer.complete(null);
        return;
      }

      if (isReloading != null && isReloading) {
        walletList.clear();
        walletList.addAll(list);
      }
      completer.complete(list);
    }).catchError((error) {
      print(error);
    });

    return completer.future;
  }

  Future<MemberUserModel> initMemberInfo() async {
    final Completer<MemberUserModel> completer = Completer();
    _memberUseCase.getMemberUserInfo().then(
          (value) => completer.complete(value),
          onError: (error) => sendErrorMessage(error),
        );
    return completer.future;
  }

  void setSwitchValue(bool value) async {
    appCurrencySetting.value = value ? Currency.krw : Currency.usd;
    await _localSaveUseCase.saveDisplayCurrency(currency: appCurrencySetting.value);
    switchAnimation.value?.reset();
    switchAnimation.value?.forward();
  }

  void next(WalletInfoModel item) {
    if (!item.name!.contains('#')) {
      RxEventBus.getInstance().postOneEvent(item);
      Get.toNamed(Routes.coinDetail);
    } else {
      Fluttertoast.showToast(msg: Lang.current.locked_up_token_no_detail);
    }
  }

  void toMoveToNft() {
    WalletInfoModel solana = walletList.value.singleWhere((wallet) => wallet.symbol == 'SOL');
    RxEventBus.getInstance().postOneEvent(solana);
    Get.toNamed(Routes.nftList);
  }
}
