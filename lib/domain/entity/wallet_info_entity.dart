import 'package:freezed_annotation/freezed_annotation.dart';

part 'wallet_info_entity.freezed.dart';
part 'wallet_info_entity.g.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/17
/// Time: 5:52 오후
@freezed
class WalletInfoEntity with _$WalletInfoEntity {
  const factory WalletInfoEntity({
    @Default(0) int walletId,
    @Default('') String walletName,
    @Default('') String publicKey,
    @Default(0) int userId,
    @Default('') String profileImageUrl,
    @Default('') String nickname,
    @Default('') String email,
    @Default(0) int favoritesId,
  }) = _WalletInfoEntity;

  factory WalletInfoEntity.fromJson(Map<String, dynamic> json) =>
      _$WalletInfoEntityFromJson(json);
}