import 'package:json_annotation/json_annotation.dart';
import 'package:staika_app/data/models/user_model.dart';

part 'platform_users_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PlatformUsersModel {
  String clientId;
  List<UserModel>? userInfos;

  PlatformUsersModel({
    required this.clientId,
    this.userInfos,
  });

  factory PlatformUsersModel.fromJson(Map<String, dynamic> json) => _$PlatformUsersModelFromJson(json);

  Map<String, dynamic> toJson() => _$PlatformUsersModelToJson(this);
}
