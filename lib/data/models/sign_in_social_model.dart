import 'package:json_annotation/json_annotation.dart';

part 'sign_in_social_model.g.dart';

@JsonSerializable()
class SignInSocialModel {
  final String deviceId;
  final String fcmToken;
  final String provider;
  final String token;
  final String appVersion;
  final String deviceModel;
  final String osVersion;
  final String platform;
  final String clientId;
  final bool forceLogin;

  SignInSocialModel({
    this.deviceId = '',
    required this.fcmToken,
    required this.provider,
    required this.token,
    required this.appVersion,
    required this.deviceModel,
    required this.osVersion,
    required this.platform,
    this.clientId = 'WALLET',
    required this.forceLogin,
  });

  factory SignInSocialModel.fromJson(Map<String, dynamic> json) => _$SignInSocialModelFromJson(json);

  Map<String, dynamic> toJson() => _$SignInSocialModelToJson(this);
}
