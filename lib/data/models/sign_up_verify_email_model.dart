import 'package:json_annotation/json_annotation.dart';

part 'sign_up_verify_email_model.g.dart';

@JsonSerializable()
class SignUpVerifyEmailModel {
  String code;
  String email;
  String clientId;
  String langKey;

  SignUpVerifyEmailModel({
    this.code = '',
    required this.email,
    this.clientId = 'WALLET',
    this.langKey = ''
  });

  Map<String, dynamic> toJson() => _$SignUpVerifyEmailModelToJson(this);
}