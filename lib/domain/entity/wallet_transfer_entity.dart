import 'package:freezed_annotation/freezed_annotation.dart';

part 'wallet_transfer_entity.g.dart';
part 'wallet_transfer_entity.freezed.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/19
/// Time: 10:19 오전
@freezed
class WalletTransferEntity with _$WalletTransferEntity {

  const factory WalletTransferEntity({
   @Default('') String signature,
    @Default('') String solscanUrl,
    @Default('') String transactionMonitorUrl,

}) = _WalletTransferEntity;

  factory WalletTransferEntity.fromJson(Map<String, dynamic> json) =>
      _$WalletTransferEntityFromJson(json);
}

