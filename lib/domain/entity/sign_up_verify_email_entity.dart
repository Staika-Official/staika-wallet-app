import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_up_verify_email_entity.g.dart';
part 'sign_up_verify_email_entity.freezed.dart';

@freezed
class SignUpVerifyEmailEntity with _$SignUpVerifyEmailEntity {
  const factory SignUpVerifyEmailEntity({
    @Default(0) int statusCode,
    required int remainingSeconds
  }) = _SignUpVerifyEmailEntity;

  factory SignUpVerifyEmailEntity.fromJson(Map<String, dynamic> json) => _$SignUpVerifyEmailEntityFromJson(json);
}