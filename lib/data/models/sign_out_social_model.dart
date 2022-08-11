import 'dart:io';

import 'package:json_annotation/json_annotation.dart';

part 'sign_out_social_model.g.dart';

@JsonSerializable()
class SignOutSocialModel {
  final String deviceId;
  final String clientId;

  SignOutSocialModel({required this.deviceId, this.clientId = 'WALLET'});

  Map<String, dynamic> toJson() => _$SignOutSocialModelToJson(this);
}
