import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/models/send_model.dart';
import 'package:staika_app/data/models/wallet_model.dart';
import 'package:staika_app/domain/entity/wallet_transfer_entity.dart';


/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/27
/// Time: 1:44 오후
class WalletModelEvent {
  late WalletItemModel model;
}

class ErrorMessageEvent{
  final String message;
  final ErrorViewType type ;
  ErrorMessageEvent(this.message,{this.type = ErrorViewType.normal} );
}

class SocialTypeEvent{
  final SocialType socialType;
  SocialTypeEvent(this.socialType);
}

class PriceEvent{
  final String secretKey;
  final double amount;
  final SendModel  sendModel;
  final WalletItemModel  itemModel;

  PriceEvent({required this.secretKey, this.amount = 0, required this.sendModel, required this.itemModel});
}
class VerificationEmailEvent {
  final String email;
  final int waitTime;
  VerificationEmailEvent({required this.email, required this.waitTime});
}

class WalletTransferEvent {
  final WalletTransferEntity transferModel;

  WalletTransferEvent(this.transferModel);
}