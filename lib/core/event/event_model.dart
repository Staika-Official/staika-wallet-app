import 'package:staika_app/core/constants/enums.dart';
import 'package:staika_app/data/models/wallet_model.dart';


/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/27
/// Time: 1:44 오후
class WalletModelEvent {
  late WalletItemModel model;
}

class SocialTypeEvent{
  final SocialType socialType;
  SocialTypeEvent(this.socialType);
}

class VerificationEmailEvent {
  final String email;
  final int waitTime;
  VerificationEmailEvent({required this.email, required this.waitTime});
}