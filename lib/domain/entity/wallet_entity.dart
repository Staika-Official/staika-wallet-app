import 'package:freezed_annotation/freezed_annotation.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/16
/// Time: 6:41 오후
part 'wallet_entity.freezed.dart';
part 'wallet_entity.g.dart';

@freezed
class WalletEntity with _$WalletEntity {
  const factory WalletEntity({
    @Default(-1) int id,
    @Default('') String publicKey,
    @Default('') String secretKey,
    @Default('') String explorerUrl,
    @Default(false) bool verified,
  }) = _WalletEntity;

  factory WalletEntity.fromJson(Map<String, Object?> json) => _$WalletEntityFromJson(json);
}
