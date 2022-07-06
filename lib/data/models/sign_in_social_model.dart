import 'package:json_annotation/json_annotation.dart';

part 'sign_in_social_model.g.dart';

@JsonSerializable()
class SignInSocialModel {
  final String deviceId;
  final String fcmToken;
  final String provider;
  final String token;

  SignInSocialModel({this.deviceId = '', required this.fcmToken, required this.provider, required this.token});

  factory SignInSocialModel.fromJson(Map<String, dynamic> json) =>
      _$SignInSocialModelFromJson(json);
  Map<String, dynamic> toJson() => _$SignInSocialModelToJson(this);
}
