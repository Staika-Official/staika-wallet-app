import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/models/estimated_fee_info_model.dart';
import 'package:staika_app/data/models/nft_detail_model.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_info_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/entity/wallet_transfer_entity.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/27
/// Time: 1:44 오후
class WalletModelEvent {
  late WalletItemModel model;
}

class ErrorMessageEvent {
  final String message;
  final Function()? onConfirm;
  final ErrorViewType type;
  final String title;

  ErrorMessageEvent(this.message, {this.onConfirm, this.type = ErrorViewType.normal, this.title = ''});
}

class SocialTypeEvent {
  final SocialType socialType;

  SocialTypeEvent(this.socialType);
}

class PriceEvent {
  String secretKey;
  double amount;
  int sendAmount;
  String sendUiAmountString;
  SendModel sendModel;
  WalletInfoModel walletItem;
  EstimatedFeeInfoModel? feeEntity;

  PriceEvent({
    this.secretKey = '',
    this.amount = 0,
    this.sendAmount = 0,
    this.sendUiAmountString = '0',
    required this.sendModel,
    required this.walletItem,
    this.feeEntity,
  });
}

class SendNftEvent {
  String secretKey;
  SendModel sendModel;
  NftDetailModel nftItem;
  WalletInfoModel walletItem;
  EstimatedFeeInfoModel? feeEntity;

  SendNftEvent({
    this.secretKey = '',
    required this.sendModel,
    required this.nftItem,
    required this.walletItem,
    this.feeEntity,
  });
}

class VerificationEmailEvent {
  final String email;
  final int waitTime;

  VerificationEmailEvent({
    required this.email,
    required this.waitTime,
  });
}

class WalletTransferEvent {
  final WalletTransferEntity transferModel;

  WalletTransferEvent(this.transferModel);
}

class SecretKeyEvent {
  final String secretKey;

  SecretKeyEvent(this.secretKey);
}

class QrEvent {
  final String address;

  QrEvent(this.address);
}

class SendMainViewIndexEvent {
  final int index;

  SendMainViewIndexEvent({
    this.index = 0,
  });
}

class SendCompletionEvent {
  final bool reload;

  SendCompletionEvent({
    this.reload = true,
  });
}

class RefreshWalletEvent {
  final bool reload;
  final WalletInfoModel wallet;

  RefreshWalletEvent({
    this.reload = true,
    required this.wallet,
  });
}

class UpdateWalletEvent {
  final WalletInfoModel wallet;

  UpdateWalletEvent({
    required this.wallet,
  });
}

class PreferenceSearchMemberSelectEvent {
  SendModel model;

  PreferenceSearchMemberSelectEvent(this.model);
}

class AddToFavouriteCompletionEvent {
  final SendModel item;
  final bool isEdit;

  AddToFavouriteCompletionEvent({
    required this.item,
    this.isEdit = false,
  });
}

class PreferenceSearchMemberTabSelectEvent {
  final bool isSelect;

  PreferenceSearchMemberTabSelectEvent({
    this.isSelect = true,
  });
}
