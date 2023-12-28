import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  int userId;
  String email;
  String nickname;
  String profileImageUrl;
  int? favoriteId;
  String? favoriteName;

  UserModel({
    required this.userId,
    this.email = '',
    this.nickname = '',
    this.profileImageUrl = '',
    this.favoriteId,
    this.favoriteName,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
