import 'package:freezed_annotation/freezed_annotation.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/16
/// Time: 6:41 오후
part 'wallet_entitiy.freezed.dart';
part 'wallet_entitiy.g.dart';

@freezed
class WalletEntity with _$WalletEntity {
  const factory WalletEntity({
    @Default('') String  name,
    required String  publicKey,
    required String  secretKey,
  }) = _WalletEntity;

  factory WalletEntity.fromJson(Map<String, Object?> json) =>
      _$WalletEntityFromJson(json);
}
