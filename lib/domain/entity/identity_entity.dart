import 'package:freezed_annotation/freezed_annotation.dart';

part 'identity_entity.g.dart';
part 'identity_entity.freezed.dart';

@freezed
class IdentityEntity with _$IdentityEntity {
  const factory IdentityEntity({
    @Default(0) int statusCode,
    required int requestId
  }) = _IdentityEntity;

  factory IdentityEntity.fromJson(Map<String, dynamic> json) => _$IdentityEntityFromJson(json);
}