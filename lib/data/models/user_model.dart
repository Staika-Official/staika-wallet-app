import 'package:json_annotation/json_annotation.dart';
part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  int id;
  bool activated;
  List<String>? authorities;
  String createdDate;
  String email;
  String login;
  String nickname;
  String phone;
  String profileImageUrl;
  String provider;
  String terminationDate;
  String userCode;

  UserModel({
    required this.id,
    this.activated = false,
    this.authorities,
    this.createdDate = '',
    this.email = '',
    this.login = '',
    this.nickname = '',
    this.phone = '',
    this.profileImageUrl = '',
    this.provider = '',
    this.terminationDate = '',
    this.userCode = '',
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
