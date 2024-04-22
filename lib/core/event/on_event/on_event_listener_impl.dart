import 'package:get/get.dart';
import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/core/event/event_bus.dart';
import 'package:staika_app/core/event/event_model.dart';
import 'package:staika_app/data/models/member_user_model.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_info_model.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/27
/// Time: 6:15 오후
class OnEventSelectWalletItemModel implements OnEventListener<WalletInfoModel> {
  final Rx<WalletInfoModel> item;

  OnEventSelectWalletItemModel(this.item) {
    RxEventBus.getInstance().oneEventRegisterListener<WalletInfoModel>(this);
  }

  @override
  void onEvent(WalletInfoModel e) {
    item.value = e;
  }

  void unregisterListener() {
    RxEventBus.getInstance().unRegisterListener(runtimeType);
  }
}

class OnEventSelectSendModel implements OnEventListener<SendModel> {
  final Rx<SendModel> item;

  OnEventSelectSendModel(this.item) {
    RxEventBus.getInstance().oneEventRegisterListener<SendModel>(this);
  }

  @override
  void onEvent(SendModel e) {
    item.value = e;
  }

  void unregisterListener() {
    RxEventBus.getInstance().unRegisterListener(runtimeType);
  }
}

class OnEventSecretKey implements OnEventListener<SecretKeyEvent> {
  final Rx<SecretKeyEvent> secretKey;

  OnEventSecretKey(this.secretKey) {
    RxEventBus.getInstance().registerListener<SecretKeyEvent>(this);
  }

  @override
  void onEvent(SecretKeyEvent e) {
    secretKey.value = e;
  }

  void unregisterListener() {
    RxEventBus.getInstance().unRegisterListener(runtimeType);
  }
}

class OnEventMemberUserModel implements OnEventListener<MemberUserModel> {
  final Rx<MemberUserModel> user;

  @override
  void onEvent(MemberUserModel user) {
    this.user.value = user;
  }

  OnEventMemberUserModel(this.user) {
    RxEventBus.getInstance().registerListener<MemberUserModel>(this);
  }

  unregisterListener() {
    RxEventBus.getInstance().unRegisterListener(runtimeType);
  }
}

class OnEventQrScan implements OnEventListener<QrEvent> {
  final Rx<QrEvent> address;

  @override
  void onEvent(QrEvent address) {
    this.address.value = address;
  }

  OnEventQrScan(this.address) {
    RxEventBus.getInstance().registerListener<QrEvent>(this);
  }

  unregisterListener() {
    RxEventBus.getInstance().unRegisterListener(runtimeType);
  }
}

class OnEventSendMainViewTabIndex implements OnEventListener<SendMainViewIndexEvent> {
  final Rx<SendMainViewIndexEvent> event;
  final WhereFromSelectMemberType type;

  OnEventSendMainViewTabIndex(this.event, this.type) {
    RxEventBus.getInstance().registerListener<SendMainViewIndexEvent>(this);
  }

  @override
  void onEvent(SendMainViewIndexEvent e) {
    if (type.index - 1 == e.index) {
      event.value = e;
    }
  }

  void unRegisterListener() {
    RxEventBus.getInstance().unRegisterListener(runtimeType);
  }
}

class OnEventCurrency implements OnEventListener<Currency> {
  final Rx<Currency> currency;

  @override
  void onEvent(Currency currency) {
    this.currency.value = currency;
  }

  OnEventCurrency(this.currency) {
    RxEventBus.getInstance().registerListener<Currency>(this);
  }

  unRegisterListener() {
    RxEventBus.getInstance().unRegisterListener(runtimeType);
  }
}

class OnEventSendCompletion implements OnEventListener<SendCoinCompletionEvent> {
  final Rx<SendCoinCompletionEvent> isReloading;

  @override
  void onEvent(SendCoinCompletionEvent isCompletion) {
    isReloading.value = isCompletion;
  }

  OnEventSendCompletion(this.isReloading) {
    RxEventBus.getInstance().registerListener<SendCoinCompletionEvent>(this);
  }

  unRegisterListener() {
    RxEventBus.getInstance().unRegisterListener(runtimeType);
  }
}

class OnEventRefreshWallet implements OnEventListener<RefreshWalletEvent> {
  final Rx<RefreshWalletEvent> refreshWalletEvent;

  @override
  void onEvent(RefreshWalletEvent e) {
    refreshWalletEvent.value = e;
  }

  OnEventRefreshWallet(this.refreshWalletEvent) {
    RxEventBus.getInstance().registerListener<RefreshWalletEvent>(this);
  }

  unRegisterListener() {
    RxEventBus.getInstance().unRegisterListener(runtimeType);
  }
}

class OnEventWalletItemUpdated implements OnEventListener<UpdateWalletEvent> {
  final Rx<UpdateWalletEvent> updateWalletEvent;

  @override
  void onEvent(UpdateWalletEvent e) {
    updateWalletEvent.value = e;
  }

  OnEventWalletItemUpdated(this.updateWalletEvent) {
    RxEventBus.getInstance().registerListener<UpdateWalletEvent>(this);
  }

  unRegisterListener() {
    RxEventBus.getInstance().unRegisterListener(runtimeType);
  }
}

class OnPreferenceSearchMemberSelect implements OnEventListener<PreferenceSearchMemberSelectEvent> {
  final Rx<PreferenceSearchMemberSelectEvent> selectEvent;

  OnPreferenceSearchMemberSelect(this.selectEvent) {
    RxEventBus.getInstance().registerListener<PreferenceSearchMemberSelectEvent>(this);
  }
  @override
  void onEvent(PreferenceSearchMemberSelectEvent e) {
    selectEvent.value = e;
  }

  unRegisterListener() {
    RxEventBus.getInstance().unRegisterListener(runtimeType);
  }
}

class OnPreferenceAddToFavouriteCompletionEvent implements OnEventListener<AddToFavouriteCompletionEvent> {
  final Rx<AddToFavouriteCompletionEvent> isReloading;

  @override
  void onEvent(AddToFavouriteCompletionEvent isCompletion) {
    isReloading.value = isCompletion;
  }

  OnPreferenceAddToFavouriteCompletionEvent(this.isReloading) {
    RxEventBus.getInstance().registerListener<AddToFavouriteCompletionEvent>(this);
  }

  unRegisterListener() {
    RxEventBus.getInstance().unRegisterListener(runtimeType);
  }
}

class OnPreferenceSearchMemberTabSelectEvent implements OnEventListener<PreferenceSearchMemberTabSelectEvent> {
  final Rx<PreferenceSearchMemberTabSelectEvent> isSelect;

  @override
  void onEvent(PreferenceSearchMemberTabSelectEvent isCompletion) {
    isSelect.value = isCompletion;
  }

  OnPreferenceSearchMemberTabSelectEvent(this.isSelect) {
    RxEventBus.getInstance().registerListener<PreferenceSearchMemberTabSelectEvent>(this);
  }

  unRegisterListener() {
    RxEventBus.getInstance().unRegisterListener(runtimeType);
  }
}
