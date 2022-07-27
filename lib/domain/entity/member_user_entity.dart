import 'package:freezed_annotation/freezed_annotation.dart';

part 'member_user_entity.freezed.dart';
part 'member_user_entity.g.dart';

/// app-flutter
/// Created by Lim JaeHyo
/// Date: 2022/07/11
/// Time: 5:46 오후
@freezed
class MemberUserEntity with _$MemberUserEntity {
  const factory MemberUserEntity({
    required int id,
    @Default('') String email,
    @Default('') String nickname,
    @Default('') String profileImageUrl,
    @Default('') String phone,
    @Default('') String userCode,
    @Default('') String provider,
    @Default(true) bool marketingChecked,
    @Default(true) bool alarmEvent,
    @Default(true) bool alarmTransaction,
  }) = _MemberUserEntity;

  factory MemberUserEntity.fromJson(Map<String, dynamic> json) => _$MemberUserEntityFromJson(json);
}
