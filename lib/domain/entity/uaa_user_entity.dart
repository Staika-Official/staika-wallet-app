import 'package:freezed_annotation/freezed_annotation.dart';

part 'uaa_user_entity.freezed.dart';
part 'uaa_user_entity.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/06
/// Time: 3:12 오후
@freezed
class UserEntity with _$UserEntity {
  const factory UserEntity({
    required int id,
    @Default('') String login,
    @Default('') String email,
    @Default(false) bool activated,
    @Default([]) List<String> authorities,
  }) = _UserEntity;

  factory UserEntity.fromJson(Map<String, dynamic> json) => _$UserEntityFromJson(json);
}
