import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:staika_app/domain/entity/token_info_entity.dart';
import 'package:staika_app/domain/entity/wallet_info_entity.dart';

part 'account_entity.freezed.dart';
part 'account_entity.g.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/17
/// Time: 5:51 오후
@freezed
class AccountEntity with _$AccountEntity {
  const factory AccountEntity({
    @Default('') String publicKey,
    required WalletInfoEntity owner,
    required TokenInfoEntity tokenInfo,
  }) = _AccountEntity;

  factory AccountEntity.fromJson(Map<String, Object?> json) =>
      _$AccountEntityFromJson(json);
}
