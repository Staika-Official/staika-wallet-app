import 'package:freezed_annotation/freezed_annotation.dart';

part 'uaa_user_entity.g.dart';
part 'uaa_user_entity.freezed.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/06
/// Time: 3:12 오후
@freezed
class UserEntity with _$UserEntity {
  const factory UserEntity({
    required bool activated,
    required List<String> authorities,
    required String createdDate,
    required String email,
    required int id,
    required String login,
    required String nickname,
    required String phone,
    required String profileImageUrl,
    required String provider,
    required String terminationDate,
    required String userCode,
  }) = _UserEntity;

  factory UserEntity.fromJson(Map<String, dynamic> json) => _$UserEntityFromJson(json);
}
