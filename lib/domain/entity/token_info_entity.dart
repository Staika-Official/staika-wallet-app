import 'package:freezed_annotation/freezed_annotation.dart';

part 'token_info_entity.freezed.dart';
part 'token_info_entity.g.dart';

/// app-flutter
/// Created by Lim JaeHyo 
/// Date: 2022/06/17
/// Time: 5:49 오후
@freezed
class TokenInfoEntity with _$TokenInfoEntity {
  const factory TokenInfoEntity({
    @Default('') String name,
    @Default('') String logoUrl,
    @Default('') String symbol,
    @Default('') String publicKey,
    @Default(0) int decimals,
  }) = _TokenInfoEntity;

  factory TokenInfoEntity.fromJson(Map<String, Object?> json) =>
      _$TokenInfoEntityFromJson(json);
}