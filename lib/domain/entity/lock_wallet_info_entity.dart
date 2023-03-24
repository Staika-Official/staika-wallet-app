import 'package:freezed_annotation/freezed_annotation.dart';

part 'lock_wallet_info_entity.freezed.dart';
part 'lock_wallet_info_entity.g.dart';

/// app-flutter
/// Created by Kang jihwan
/// Date: 2023/03/23
/// Time: 3:02 오후
@freezed
class LockWalletInfoEntity with _$LockWalletInfoEntity {
  const factory LockWalletInfoEntity({
    @Default('') String address,
    @Default('') String transaction,
    @Default('') String createdDate,
    @Default('') String tokenAddress,
    @Default(0) int amount,
  }) = _LockWalletInfoEntity;

  factory LockWalletInfoEntity.fromJson(Map<String, dynamic> json) => _$LockWalletInfoEntityFromJson(json);
}
