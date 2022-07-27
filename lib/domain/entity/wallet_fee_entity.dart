import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:staika_app/domain/entity/feeInfo_entity.dart';

part 'wallet_fee_entity.freezed.dart';
part 'wallet_fee_entity.g.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/07/19
/// Time: 10:30 오전 
@Freezed(
  equal: false
)
class WalletFeeEntity with _$WalletFeeEntity {
  const factory WalletFeeEntity({
    @Default(DestinationEntity()) DestinationEntity destination,
    @Default(FeeInfoEntity()) FeeInfoEntity fee,
    @Default('') String feeSumUI,

}) = _WalletFeeEntity;
  
  factory WalletFeeEntity.fromJson(Map<String, dynamic> json) => _$WalletFeeEntityFromJson(json);
}

@freezed
class DestinationEntity with _$DestinationEntity {
  const factory DestinationEntity({
    @Default(0)int amount,
    @Default('')String status,
    @Default('')String uiAmountString,

}) = _DestinationEntity;
  
  factory DestinationEntity.fromJson(Map<String, dynamic> json) =>
      _$DestinationEntityFromJson(json);
}