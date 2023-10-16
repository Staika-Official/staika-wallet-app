import 'package:freezed_annotation/freezed_annotation.dart';

part 'wallet_member_search_entity.freezed.dart';
part 'wallet_member_search_entity.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/15
/// Time: 11:38 오전
@freezed
class WalletMemberEntity with _$WalletMemberEntity {
  const factory WalletMemberEntity({
    @Default(-1) int id,
    @Default(-1) int userId,
    @Default('') String favoritesName,
    @Default('') String nickname,
    @Default('') String email,
    @Default('') String profileImageUrl,
    @Default('') String address,
    // @Default('') String email,
    // @Default(-1) int favoritesId,
    // @Default('') String favoritesName,
    // @Default('') String nickname,
    // @Default('') String profileImageUrl,
    // @Default('') String publicKey,
    // @Default(-1) int userId,
    // @Default(-1) int walletId,
    // @Default('') String walletName,
  }) = _WalletMemberSearchEntity;

  factory WalletMemberEntity.fromJson(Map<String, dynamic> json) => _$WalletMemberEntityFromJson(json);
}
