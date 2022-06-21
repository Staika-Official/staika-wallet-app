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
    @Default('') String publicKey,
    @Default('') String secretKey,
    required String address,
    @Default('') String memberIcon,
    @Default('') String memberName,
    @Default('') String memberEmail,
    @Default('') String favoritesName,
  }) = _WalletInfoEntity;

  factory WalletInfoEntity.fromJson(Map<String, Object?> json) =>
      _$WalletInfoEntityFromJson(json);
}