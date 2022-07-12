import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:staika_app/domain/entity/amount_entity.dart';
import 'package:staika_app/domain/entity/token_info_entity.dart';
import 'package:staika_app/domain/entity/wallet_info_entity.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/06/16
/// Time: 5:29 오후
part 'account_info_entity.freezed.dart';
part 'account_info_entity.g.dart';


@freezed
class AccountInfoEntity with _$AccountInfoEntity {
  const factory AccountInfoEntity({
    @Default('') String publicKey,
    @Default(0) int statusCode,
    required WalletInfoEntity owner,
    required TokenInfoEntity tokenInfo,
    required AmountEntity balance,
  }) = _AccountInfoEntity;

  factory AccountInfoEntity.fromJson(Map<String, dynamic> json) =>
      _$AccountInfoEntityFromJson(json);
}


